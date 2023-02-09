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
		# Issue the request
		response=$(curl https://api.openai.com/v1/completions \
		  -H "Content-Type: application/json" \
		  -H "Authorization: Bearer $OPENAI_API_KEY" \
		  -d "{$request}")

		# Parse the response
		[[ $response =~ \"text\":\"(.*)\",\"index\" ]] && echo -e "${BASH_REMATCH[1]}" || echo Computer says no

		# Give the computer a breather
		sleep 2

        else
		# If it's not a query then just print the line
		echo $line
	fi
done

