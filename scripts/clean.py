rawFileName = input("Input File Name: ")
cleanFileName = input("Output File Name: ")

rawFile = open(rawFileName, "r", encoding="utf-16")
cleanedFile = open(cleanFileName, "w", encoding="utf-16")

for line in rawFile:
    x = line.replace('"', '')
    cleanedFile.write(x)