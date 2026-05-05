# alphabets.gd
# This script contains functions to load alphabet assets for various languages.
class_name AlphabetLoader
extends Node

func load_alphabets() -> Dictionary:
	var combined = {}

	var eng = AlphabetEng.new()
	for key in eng.load_english().keys():
		combined["eng_" + key] = eng.load_english()[key]

	var jap = AlphabetJap.new()
	for key in jap.load_japanese().keys():
		combined["jap_" + key] = jap.load_japanese()[key]

	var ara = AlphabetAra.new()
	for key in ara.load_arabic().keys():
		combined["ara_" + key] = ara.load_arabic()[key]

	return combined
