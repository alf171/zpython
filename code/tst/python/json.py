# depth=1
root = Json.loads('{"foo": 42}')
print(root["foo"].as_int())

# depth=3
root = Json.loads('{"model": {"vocab": {"a": 64}}}')
print(root["model"]["vocab"]["a"].as_int())

# nested
root = Json.loads('{"a": 1, "b": 2, "c": 3}')
print(root["c"].as_int())
print(root.as_int_dict())


strings = Json.loads('["a b", "ab c", "abc d"]').as_string_list()
print(strings)
