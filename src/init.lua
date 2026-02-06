-- This file inits some modules
-- 이 파일은 모듈들을 불러오고 초기화 하는데 사용되요.

local _G.core = {} -- Create a global core table

-- Loading Libraries
_G.core.cjson = require("cjson.safe") -- JSON library
_G.core.jwt = require("resty.jwt") -- JWT library
_G.core.http = require("resty.http") -- HTTP library
_G.core.redis = require("resty.redis") -- Redis library, but not using in this proj


-- ima use ex key for this tuto
-- 진짜 키를 공유할 순 없으니 예제 키를 좀 사용할게요.
_G.JWT_KEY = "example_key" 
if _G.JWT_KEY == nil then
    ngx.log(ngx.ERR, "JWT_KEY is not set")
    ngx.status(500) -- Internal Server Error, also u can use 'ngx.HTTP_INTERNAL_SERVER_ERROR' <- 이거 대신 써도 됨
    local res = {
        err_code = "INTERNAL_SERVER_ERROR",
        message = "JWT_KEY is not set"
    }
    ngx.say(_G.core.cjson.encode(res))
    return ngx.exit(500)
end

-- example roles
_G.ROLES = {
    ROLE_1 = 1,
    ROLE_2 = 2,
    ROLE_3 = 3
}

-- Maxmind 
-- 맥스마인드 세팅 & ipmatcher
local prefix = ngx.config.prefix()
local maxmind = require("resty.maxminddb")

local ok, err = maxminddb.init({
    country = prefix .. "database/GeoLite2-Country.mmdb",
    asn     = prefix .. "database/GeoLite2-ASN.mmdb"
})
