class JsonWebToken
  SECRET_KEY = Rails.application.secret_key_base

  def self.encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, SECRET_KEY)
  end

 def self.decode(token)
  decoded = JWT.decode(token, SECRET_KEY)[0]
  HashWithIndifferentAccess.new(decoded)

 rescue
  nil
end

end

#########################     PRACTICE AGAIN     ######################


# class JsonWebToken
#   SECRET_KEY = rails.application.secret_key_base  #secret passowrd used to create token  and verify token

#   def self.encode(payload, exp = 24.hours.from_now) # payload is data to be stored in token 
#     payload[:exp] = exp.to_i# convert in integer(seconds)
#     JWT.encode(payload, SECRET_KEY)  # create token
#   end

#   def self.decode(token)
#     decoded = JWT.decode(token, SECRET_KEY)[0] # decode token
#     HashWithIndeffrentAccess.new(decoded) # it convert decoded data into hash like decode["user_id"] and etc
#   rescue  
#     nil
#   end
# end


# class JsonWebToken

#   SECRET_KEY = rails.application.secret_key_base

#   def self.encode(payload, exp = 24.hours.from.now)
#     payload[:exp] = exp.to.i
#     JWT.encode(payload, SECRET_KEY)
#   end

#   def self.decode(token)
#     decoded = JWT.decode(token, SECRET_KEY)[0]
#     HashWithIndifferentAccess.new(decoded)
#   rescue
#     nil
#   end
# end