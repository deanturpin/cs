# Check if there's an API key in the environment
[[ -z $OPENAI_API_KEY ]] && echo OPENAI_API_KEY not set && exit 1

# Parse each line of the markdown and fill in the answers with OpenAI
cat README.md | while read line; do
	
	# If the line starts and ends with {curly braces} then the contents will be sent as a prompt
        if [[ $line =~ ^\{(.*)\}$ ]]; then

		# Create request
		prompt=${BASH_REMATCH[1]}
		request="
		  \"model\": \"text-davinci-003\",
		  \"prompt\": \"$prompt\",
		  \"temperature\": 0.7,
		  \"max_tokens\": 1024,
		  \"top_p\": 1,
		  \"frequency_penalty\": 0.0,
		  \"presence_penalty\": 0.0
		  "
		# Request a few times
		for i in {1..10}; do

			echo TRY $i... >&2

			# Issue the request
			response=$(curl --max-time 20 https://api.openai.com/v1/completions \
			  -H "Content-Type: application/json" \
			  -H "Authorization: Bearer $OPENAI_API_KEY" \
			  -d "{$request}")

			# Check if it failed
			if [[ $response =~ \"server_error\" ]]; then
				echo RETRY $i... >&2
				continue
			fi
			
			# Parse the good response
			if [[ $response =~ \"text\":\"(.*)\",\"index\" ]]; then
			       	echo -e "${BASH_REMATCH[1]}"
				break
			else
				echo \"$response\"
			fi
		done

        else
		# If it's not a query then just print the line
		echo $line
	fi
done

