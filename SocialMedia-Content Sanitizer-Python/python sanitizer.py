import re
import os

posts = [
    "User123 Hello students! Visit https://schoolportal.com for homework updates.",
    "User456 You are stupid and this is bad behavior.",
    "User123 Check results here http://resultsportal.com now.",
    "User789 Idiot comment detected. Visit https://unsafe-link.net",
    "User456 Welcome everyone. Have a productive day!",
    "User123 Bad words should not be allowed in school platform."
]

banned_words = ["bad", "toxic", "hate", "stupid", "idiot",
                "dumb", "fool", "jerk", "loser", "nonsense", "trash"]

total_posts = len(posts)
safe_posts = 0
flagged_posts = 0
total_links = 0
cleaned_posts = 0

summary = {}
all_links = []
safe_posts_file = []

def censor_words(message):
    found_words = []

    for word in banned_words:
        if word in message.lower():
            found_words.append(word)

        message = message.replace(word, "***")
        message = message.replace(word.capitalize(), "***")
        message = message.replace(word.upper(), "***")

    return message, found_words

def extract_links(message):
    links = []
    words = message.split()

    for item in words:
        if item.startswith("http"):
            links.append(item)

    return links

def moderate_post(post_text):
    clean_post, banned_found = censor_words(post_text)
    links_found = extract_links(post_text)
    return clean_post, banned_found, links_found

for index, post in enumerate(posts, start=1):

    words = post.split()
    username = words[0]
    message = " ".join(words[1:])

    if username not in summary:
        summary[username] = 0

    print("\nPost Number :", index)
    print("-" * 55)

    print("User Name      :", username)
    print("Original Post  :")
    print(message)

    cleaned_post, bad_words, links = moderate_post(message)

    print("\nSanitized Post :")
    print(cleaned_post)

    safe_posts_file.append(username + " " + cleaned_post)

    if len(bad_words) > 0:
        print("\nBlocked Words :", ", ".join(bad_words))
        flagged_posts += 1
        cleaned_posts += 1
        summary[username] += 1
    else:
        print("\nBlocked Words : None")
        safe_posts += 1

    if len(links) > 0:
        print("Detected Links:", ", ".join(links))
        total_links += len(links)

        for link in links:
            all_links.append(link)
    else:
        print("Detected Links: None")

    if len(bad_words) > 0:
        print("Post Status   : FLAGGED FOR REVIEW")
    else:
        print("Post Status   : APPROVED")

with open("links_found.txt", "w") as file:
    for link in all_links:
        file.write(link + "\n")

with open("safe_posts.txt", "w") as file:
    for line in safe_posts_file:
        file.write(line + "\n")

print("\n" + "=" * 55)
print("             FINAL SCREENING REPORT")
print("=" * 55)
print("Total Posts Screened :", total_posts)
print("Cleaned             :", cleaned_posts)
print("Blocked             :", flagged_posts)
print("Approved Posts      :", safe_posts)
print("Total Links Found   :", total_links)
print("Summary Dictionary  :", summary)
print("Links File Path     :", os.path.abspath("links_found.txt"))
print("Safe File Path      :", os.path.abspath("safe_posts.txt"))
print("System Status       : Screening Completed Successfully")
print("=" * 55)