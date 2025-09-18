class PhoneBook
    def initialize
        @entries = {}
        @listed_numbers = {}
    end

    def add(name, number, is_listed)
        return false if @entries.has_key?(name)

        return false unless number.match(/^\d{3}-\d{3}-\d{4}$/)

        if is_listed && @listed_numbers[number] == true
            return false
        end

        @entries[name] = { number: number, listed: is_listed }

        if is_listed
            @listed_numbers[number] = true
        end

        return true
        raise Exception, "Not implemented"
    end

    def lookup(name)
        return nil unless @entries.has_key?(name)
        entry = @entries[name]

        if entry[:listed]
            return entry[:number]
        else
            return nil
        end
        raise Exception, "Not implemented"
    end

    def lookupByNum(number)
        @entries.each do |name, entry|
            if entry[:number] == number && entry[:listed]
                return name
            end
        end
        return nil
        raise Exception, "Not implemented"
    end

    def namesByAc(areacode)
        result = []

        @entries.each do |name, entry|
            if entry[:number].start_with?(areacode + "-")
                result << name
            end
        end

        return result
        raise Exception, "Not implemented"
    end
end
