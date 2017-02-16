# Shell-Address-Book-Manager

# Sources
[bash getopts](http://wiki.bash-hackers.org/howto/getopts_tutorial)

[awk manual](http://www.grymoire.com/Unix/Awk.html)

[Newline string to array](http://stackoverflow.com/questions/19771965/split-bash-string-by-newline-characters)

[Dialog Box examples](http://linuxcommand.org/lc3_adv_dialog.php)

[Dialog Form Option Example](http://www.linuxquestions.org/questions/linux-general-1/how-to-create-multiple-input-box-in-same-window-using-dialog-4175426474/)

[Replace tabs and newlines with spaces using sed](http://serverfault.com/questions/431167/sed-replace-all-tabs-and-spaces-with-a-single-space)



# Limitations

## Concurrency
Simply put, don't run more than 1 of this script at once

## Incomplete Records
The add functionality will not allow an entry record to be inserted

## Duplicate Entries
These are allowed an either can be removed or modified

## Copy-Pasted Code
Sorry, but it happened a few places

## Sorting/Ordering
This is not done because there was no requirement to do so

## Empty-ish keys
Completely empty records cannot be entered, but a records with only an email may be entered. Since lookup is not performed on the email field, this record cannot be retrieved.

# Assumtions

## Options/Arguments

### Key Argument for Lookup, Edit, and Remove
If there is white space, double quote this so that the script can retrieve it as one argument.
If a key with white space is given with white space, either the program usage will be displayed or only the first word will be used.

### Example usage

Look up records containing Bob Kramer: ```./abook.sh "Bob Kramer"``` This will also find keys like ***Dr.Bob Kramers***

Select a record to edit containing Bob Kramer: ```./abook.sh -e "Bob Kramer"```

Select a record to remove containing Bob Kramer: ```./abook.sh -r "Bob Kramer"```

Add a record: ```./abook.sh -a```