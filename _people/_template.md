---
layout: person
slug: # Unique identifier: the documented year of birth or baptism, then name
name: ''
full-name:
alt-names: [] # Maiden names
alt-spelling: [] # Variations in spelling
major_generation:
minor_generation:
generation:
  major: # Single digit, i.e. 3
  display: '' # Decimal, i.e. 3.15
  sort: # Thousands, i.e. 3150, where the first digit is the major generation; Second two digits are the number within that generation, anything under 10 has a leading zero, and the last digit is reserved when there are sub-generation numbers; i.e. 3151 which correlates to 3.15.1
revised-date: # Last time this information was updated

# If only the baptism date exists, we use that for an approximate birth date
# though, of course, there is no guarantee baptism quickly followed birth. Use 'about XXXX'

born:
  date: # If no born date but a baptizes date, add 'about YYYY' here
  location:
baptized:
  date:
  location:

# If only the buried date exists, we use that for an approximate death date
# though, of course, there is no guarantee burial quickly followed death. Use 'about XXXX'

death:
  date: '?' # If not date or death or burial, at least add a question mark. If no death date but a burial date, add 'about YYYY' here
  location:
buried:
  date:
  location:
age-at-death: # Use https://www.timeanddate.com/date/durationresult.html to calculate duration

# If parent names are strings, not unique slugs, they MUST match in order for children to be queried
father:
mother:

# If the spouse has no page of their own, use the FrontMatter below to store their metadata
# Otherwise, use the unique IDs for spouse and union only

partners:
  - spouse:
    union:
    union-date: # Store here if no union exists in data.children
    union-location: # Store here if no union exists in data.children
    spouse-parents:
    spouse-born:
    spouse-born-location:
    spouse-death:
    spouse-buried:

---

