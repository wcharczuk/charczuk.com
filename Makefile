BUCKET := charczuk.com
DISTRIBUTION := E2IPGFOQCZDOJC

.PHONY: run deploy

run:
	@python3 -m http.server 8000 --directory static

# --delete removes anything in the bucket that is not in ./static
deploy:
	aws s3 sync ./static s3://$(BUCKET) --region us-west-1 --delete --acl public-read --exclude "*.DS_Store" --no-progress
	aws cloudfront create-invalidation --distribution-id $(DISTRIBUTION) --paths "/*"
