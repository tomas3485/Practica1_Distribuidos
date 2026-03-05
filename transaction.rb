def get_transactions_data
  transactions_block ||= []

  loop do
    puts "\nEnter your name for the new transaction"
    from = gets.chomp.strip
    next puts("Name cannot be empty.") if from.empty?

    puts "\nWhat do you want to send?"
    what = gets.chomp.strip
    next puts("Item cannot be empty.") if what.empty?

    qty = nil
    loop do
      puts "\nHow much quantity?"
      input = gets.chomp.strip
      if input.match?(/^\d+$/) && input.to_i > 0
        qty = input.to_i
        break
      else
        puts "Quantity must be a positive number."
      end
    end

    puts "\nWho do you want to send it to?"
    to = gets.chomp.strip
    next puts("Recipient cannot be empty.") if to.empty?

    puts "\nFrom where do you send it?"
    location = gets.chomp.strip
    next puts("Location cannot be empty.") if location.empty?

    transaction = {
      from: from,
      to: to,
      what: what,
      qty: qty,
      location: location
    }

    transactions_block << transaction

    loop do
      puts "\nDo you want to make another transaction for this block? (Y/n)"
      new_transaction = gets.chomp.strip.downcase

      if new_transaction == "y"
        break
      elsif new_transaction == "n"
        return transactions_block
      else
        puts "Please enter 'Y' or 'n'."
      end
    end
  end
end