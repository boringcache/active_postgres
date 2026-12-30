module ActivePostgres
  class Configuration
    module PgBackRestPolicy
      QUEUE_SIZE = /\A([0-9]+)([bB]|[kKmMgGtTpP](?:[iI]?[bB])?)?\z/
      QUEUE_SIZE_UNITS = %w[b k m g t p].freeze
      QUEUE_SIZE_LIMIT = 4 * (1024**5)

      private

      def validate_pgbackrest!
        return unless component_enabled?(:pgbackrest)

        pg_config = component_config(:pgbackrest)
        retention_full = pg_config[:retention_full]
        retention_archive = pg_config[:retention_archive]
        if retention_full && retention_archive && retention_archive.to_i < retention_full.to_i
          raise Error, 'pgbackrest.retention_archive must be >= retention_full for PITR safety'
        end
        raise Error, 'pgbackrest.repo_block requires repo_bundle' if pg_config[:repo_block] && !pg_config[:repo_bundle]

        queue_max = pg_config[:archive_push_queue_max]
        return if queue_max.nil? || queue_size_bytes(queue_max).between?(1, QUEUE_SIZE_LIMIT)

        raise Error, 'pgbackrest.archive_push_queue_max must be a size from 1B to 4PiB, such as 64GiB'
      end

      def queue_size_bytes(value)
        count, unit = QUEUE_SIZE.match(value.to_s)&.captures
        return 0 unless count

        count.to_i * (1024**QUEUE_SIZE_UNITS.index((unit || 'b')[0].downcase))
      end
    end
  end
end
