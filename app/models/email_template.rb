class EmailTemplate < ApplicationRecord
	def render_for(contact)
	    result = body.dup
	    result.gsub!('{Contact.name}', contact.name)
	    result.gsub!('{Contact.email}', contact.email)
	    result.gsub!('{Organization.name}', contact.organization.name)
	    result.gsub!('{Organization.email}', contact.organization.email)
	    result.gsub!('{Portfolio.best_performance}', contact.best_performance.to_s)
	    result.gsub!('{Portfolio.worst_performance}', contact.worst_performance.to_s)
	    result
  	end
end
