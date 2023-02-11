#!/bin/bash

# Check if there's an API key in the environment
# [[ -z $OPENAI_API_KEY ]] && echo OPENAI_API_KEY not set && exit 1

# Get the input file if there is one
input_file=$1

# Check if single param
# $# -eq 1

# Exit if the response is bad API token
#
#
#
# if [[ $# -eq 0 ]]; then

readonly arg_count=$#
readonly zero_arg=$0
readonly first_arg=$1
readonly second_arg=$2
readonly all_args=$*

# Dump startup debug to stderr so it doesn't get in the normal output
# while :; do

	# Process stdin and write to stdout
	# bash openai.sh < README.md
	
	# Process a single file and update the file inline
	# bash openai.sh README.md
	
	# Process all params as a query (aka prompt)
	# bash openai.sh poem about c++

	# echo arg_count=$arg_count
	# echo zero_arg=$zero_arg
	# echo first_arg=$first_arg
	# echo second_arg=$second_arg
	# echo all_args=$all_args

	# echo
	# echo what are we processing?
	# if [[ $arg_count -eq 0 ]]; then
	# 	echo processing stdin
	# elif [[ $arg_count -eq 1 ]]; then
	# 	echo processing a file
	# 	# TODO Check it exists?
	# else
	# 	echo processing a prompt
	# fi

# 	break
# done >&2

# Construct and make an OpenAI query
openai_query () {

	# Check if a query has been provided, otherwise use a default
	local prompt="haiku about c++"
	[[ -z $* ]] || prompt=$*

	# Create request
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
	curl --silent --max-time 20 https://api.openai.com/v1/completions \
	  -H "Content-Type: application/json" \
	  -H "Authorization: Bearer $OPENAI_API_KEY" \
	  -d "{$request}"
}

# Constant
readonly openai_error=OpenAI timeout

# Check the response for various errors
validate_response () {

	local response=$*

	# Check if it was a good response
	if [[ $response =~ \"text\":\"(.*)\",\"index\" ]]; then
		echo -e "${BASH_REMATCH[1]}" | tail -n +3
		return
	fi

	# Or an API key issue
	if [[ $response =~ Incorrect\ API\ key\ provided ]]; then
		echo Incorrect API key provided
		return
	fi

	# Or something else
	echo $openai_error: computer says no
}

# Processing stdin _or_ a file
if [[ $arg_count -eq 0 ]] || [[ $arg_count -eq 1 ]]; then

	# By magic this works for both
	# If first arg is undefined, cat just passes on stdin
	cat $first_arg | while read line; do
	
		# If the line starts and ends with a brace, then make OpenAI query	
		if [[ $line =~ ^\{(.*)\}$ ]]; then
			prompt=${BASH_REMATCH[1]}
			validate_response $(openai_query $prompt)
		else
			echo $line
		fi
	done

	exit 0
fi

# Processing a prompt
if [[ $arg_count -ge 1 ]]; then
	
	# Send query and check the response
	response=$(openai_query $all_args)
	validate_response $response

	exit 0
fi

# TODO Check if file exists?
# TODO Check if it was a bad API key
# TODO Check if was a timeout

# exit 0
# 
# # If it's not a file then use the params as the prompt
# if [[ ! -f $input_file ]]; then
# 
# 	echo No file input so parsing as a prompt: $input_file >&2
# 
# 	# Create request
# 	prompt=$*
# 	request="
# 	  \"model\": \"text-davinci-003\",
# 	  \"prompt\": \"$prompt\",
# 	  \"temperature\": 0.7,
# 	  \"max_tokens\": 1024,
# 	  \"top_p\": 1,
# 	  \"frequency_penalty\": 0.0,
# 	  \"presence_penalty\": 0.0
# 	  "
# 	# echo TRY: $request...
# 
# 	# Issue the request
# 	response=$(curl --max-time 20 https://api.openai.com/v1/completions \
# 	  -H "Content-Type: application/json" \
# 	  -H "Authorization: Bearer $OPENAI_API_KEY" \
# 	  -d "{$request}")
# 
# 	# Check if it was a good response
# 	[[ $response =~ \"text\":\"(.*)\",\"index\" ]] && echo -e "${BASH_REMATCH[1]}" || echo $response
# 
# 	exit 0
# fi
# 
# # Parse each line of the markdown and fill in the answers with OpenAI
# cat $input_file | while read line; do
# 	
# 	# If the line starts and ends with {curly braces} then the contents will be sent as a prompt
#         if [[ $line =~ ^\{(.*)\}$ ]]; then
# 
# 		# Create request
# 		prompt=${BASH_REMATCH[1]}
# 		request="
# 		  \"model\": \"text-davinci-003\",
# 		  \"prompt\": \"$prompt\",
# 		  \"temperature\": 0.7,
# 		  \"max_tokens\": 1024,
# 		  \"top_p\": 1,
# 		  \"frequency_penalty\": 0.0,
# 		  \"presence_penalty\": 0.0
# 		  "
# 		# Request a few times
# 		for i in {1..10}; do
# 
# 			echo TRY $i... >&2
# 
# 			# Issue the request
# 			response=$(curl --silent --max-time 20 https://api.openai.com/v1/completions \
# 			  -H "Content-Type: application/json" \
# 			  -H "Authorization: Bearer $OPENAI_API_KEY" \
# 			  -d "{$request}")
# 
# 			# Check if it was a good response
# 			if [[ $response =~ \"text\":\"(.*)\",\"index\" ]]; then
# 			       	echo -e "${BASH_REMATCH[1]}"
# 
# 				# Get out of here!
# 				break
# 			else
# 				echo $response
# 			fi
# 
# 			# Try again if it was a bad response or a timeout
# 			echo FAIL >&2
# 		done
# 
#         else
# 		# If it's not a query then just print the line
# 		echo $line
# 	fi
# done
# 
