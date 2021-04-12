require 'ruby-kafka'
class KafkaConsumerJob < ApplicationJob

def perform
  # in the localhost .new([ broker's ip address with port or if running on the local machine than edit only port number ])
  kafka = Kafka.new(["localhost:9092"], client_id: "6S8bTDoIS7SAt8SB9smn_Q")

  # add new group.id = consumer-1 in /usr/local/bin/consumer.properties for ubuntu
  # or /usr/local/etc/kafka/consumer.properties in case of mac-os
  consumer = kafka.consumer(group_id: "consumer-1-consumer-group", offset_commit_interval: 5)

  # replace the test with your topic name
  consumer.subscribe("test", start_from_beginning: true)
  
  Signal.trap("TERM") { consumer.stop }

  consumer.each_message(automatically_mark_as_processed: false) do |message|
    puts '*' * 10
    puts message.value
    puts '*' * 10
    message = message
    consumer.mark_message_as_processed(message)
    consumer.commit_offsets
    
    # pass "TERMINATENOW" to terminate the consumer listening
    content = eval(message[:value])
    content = content[:value]
    if content == "TERMINATENOW"
      puts "***** Terminating the Process *****"
      consumer.stop
    end  
  end
end

end