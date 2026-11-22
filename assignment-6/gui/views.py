"""
views.py

all views that can be run 
"""

HUMAN_CONVERSATION_SUMMARY="""
SELECT *
FROM user_conversation_summary;
"""


MODEL_RESPONSE_SUMMARY="""
SELECT *
FROM model_response_summary;
"""


BILLING="""
SELECT *
FROM billing;
"""


PROMPT_OVERVIEW="""
SELECT *
FROM prompt_overview;
"""


USAGE_OVERVIEW="""
SELECT * 
FROM usage_overview;
"""


ACTIVE_MODELS_NOT_USED="""
SELECT *
FROM active_models_not_used;
"""
