## provider

provider(provider_id, name, email, phone, address, website, terms_url, provider_since, status)

<u>**Candidate keys:**</u>
- provider_id PRIMARY KEY
- name UNIQUE NOT NULL

**Functional Dependencies**

1. *FD1:*
    provider_id --> name, email, phone, address, website, terms_url, provider_since, status

    since provider_id is the primary key, each provider then has one value for each attribute.

2. *FD2:*
    name --> provider_id, email, phone, address, website, terms_url, provider_since, status

    since name is unique and not null, each name identifies one provider. 

**3NF**

- *Partial dependencies:*
    None, as both candidate keys are single attributes
    



