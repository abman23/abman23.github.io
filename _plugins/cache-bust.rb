# based on https://distresssignal.org/busting-css-cache-with-jekyll-md5-hash
# https://gist.github.com/BryanSchuetz/2ee8c115096d7dd98f294362f6a667db
module Jekyll
    module CacheBust
        class CacheDigester
            require 'digest/md5'
            require 'pathname'

            attr_accessor :file_name, :directory, :build_token

            def initialize(file_name:, directory: nil, build_token: '')
                self.file_name = file_name
                self.directory = directory
                self.build_token = build_token
            end

            def digest!
                [file_name, '?', Digest::MD5.hexdigest(file_contents + version_token)].join
            end

            private

            # The deploy runs PurgeCSS over every stylesheet in assets/css after the build and keeps
            # only the selectors the generated HTML uses. The deployed file can therefore change while
            # its source stays the same (e.g. a layout switching from .col-sm-8 to .col-sm-10), so a
            # hash of the source alone leaves returning visitors on a stale copy. Stylesheets get the
            # build time mixed in, which gives them a fresh URL on every deploy.
            def version_token
                purged_stylesheet? ? build_token : ''
            end

            def purged_stylesheet?
                file_name.include?('assets/css/') && file_name.end_with?('.css')
            end

            def directory_files_content
                target_path = File.join(directory, '**', '*')
                Dir[target_path].map{|f| File.read(f) unless File.directory?(f) }.join
            end

            def file_content
                local_file_name = file_name.slice((file_name.index('assets/')..-1))
                File.read(local_file_name)
            end

            def file_contents
                is_directory? ? file_content : directory_files_content
            end

            def is_directory?
                directory.nil?
            end
        end

        def bust_file_cache(file_name)
            CacheDigester.new(file_name: file_name, directory: nil, build_token: build_token).digest!
        end

        def bust_css_cache(file_name)
            CacheDigester.new(file_name: file_name, directory: '_sass', build_token: build_token).digest!
        end

        private

        def build_token
            @context.registers[:site].time.to_i.to_s
        end
    end
end

Liquid::Template.register_filter(Jekyll::CacheBust)