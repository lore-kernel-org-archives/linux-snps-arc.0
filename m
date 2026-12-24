Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFAB606A31A
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TDfPzaIj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAip6c76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tn0zadC1JPOErW7bmSJOR860HZWMC8CATPGH3fI2F7M=; b=TDfPzaIjg4s9sCeWo0hZkGilGM
	IjCdY7U45kaBwZ6wQi/kZN/D3/6oMfyezic8PE127xf3y8RiCn7RVZC/JU913JeLhhNGfNRJ/Gzgo
	+7C+Wb2e6AB5K+kQ+Vu0KCbuDCuNqpxG+j0c82Pto3Yecb34yQbdse9aKZfiMHaBvapQyI6ZKDyWp
	k2gG6ElYhLaWp3xuzKGvUANQI+Hv+FN982PTTPmdeC8LHF47aSwkA7XdWjwo6MghoyKDwM9M81Tor
	rOAy4xeYUZCLddQ9dNirHgmeejxlns6pT7J/y5u5QG1IZwrLUlZgfZSN3QkbPf0xjn0HuTi7hzU3Y
	Do51W4dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgZ-0000000EHYy-3zDo;
	Thu, 24 Dec 2026 01:32:03 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfw-0000000EH3K-0Qfv
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:26 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8665b74fb4fso1389003a34.3
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=xAip6c76deyE6zuavulhVsat4O6mY6rFNQIAX62c7Acnxm2E2JV059A0Oz9EXatBrS
         uVypcr1ar9fWSpfCpN80sdPgGtb1KDFKCr4uGCgAl3BGmXcS81MLzesADRi6V02dHxlE
         EZQTVIec4j8/WBWza1cr8dYhsL81CbZ3AkIb53BAuI52lmBOsVoRBqZZkC6OnGZiVzan
         26yueI+4xaJCQyu2HHz7RlWWVWjfjzKzi2thLzaC/6SFCSRMehiqriFM6rsqlgnqezmo
         TLzGvaNkibj8mgGNS5/lWBIdZGOcKbX7XXwRnrsEO1Xb9UmIFzGqdoA0alUFGJIc7ip6
         fxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=sP8sik1BnW5iERWATkXAPWfvxGgTQBzrUH/7TGsprWjLhy4U9DsZqPsn6cyCfMFOe2
         73PydcbU9nLck1d2XP9Yf5dh8+CobMvXjDdLa/QMsPFH+BcmiWj0/AwgzQpOY+iJJOf7
         AqqMX2+Scjk0zeDJOGcsdr8d0FdMw31VpycFlpeOS5tFsaJSyrJrP/kViN2aE6wfeSY5
         DlSn2G/mAQ7gqf2IFFagUlw1PhCuKNX8sgdCmcAh6CyKYTTiJqK3gdfJYph0NG5p5pUm
         01SgGA3PbM9jcTeZmKJFrxLxZkX+gWoGTWha82jS/TNKZRKlCkmgdZYy71DUg0ZYosRU
         YdpA==
X-Forwarded-Encrypted: i=1; AL+hErG/LLUJ5O1vulzd1txND+UYbkKYoN1Njx6zKl2G9pCrvP0MvEjGQqV6SpaVNfTjE1odCjH/OxiOHykfHnNJBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdh9xfQvFgVArmMUkcvAQ5h8E9m6RTOnMDMGQrT5ogovnf7Tk3
	6kl4ToDVXfvFXYsZimq3gJeqhsjlYhP9N0WI8A9EXab5LBUNSH0rDrPv
X-Gm-Gg: AZFdTZdJZckdR2k80uj0JAr7WK/rtzq4cp32ruJ8id33+WyWqJqzIe3LIPPp7R5uhpJ
	7x+GbGz1wIyICMRzlVbsiGGMtbjuliUPo5LvZLcZuw9TIz3cPRIipa967apWxpRVZdYg32mMkXq
	PjDK7rryu3mmsIS3j8cCyLnF9+q8rY1acrlrx0KecW3HxWwGAf1k9oxpmGIYGYWJK/bxZLiDcFU
	fNDlxu1PFjsEN+xHPYn6My5zZEnmKQMoZSVUQBAwBhyB1k/A8Uc1KWK5AzRlyWIwC6V21+SJEXI
	m2pyuQGXtnKtpP9MervJ9KN8d8dqAShnGq/MyCNlDkB69GFyWFwcqHLqiFea3gLcc/tAcAjRm8Q
	RSMVASIi05h2uf5IleMxFRqI+LnH70rjZw2C7BJ0u7UQ73l3J74LKiA7/W8G82UZlnXX4npG/cg
	Nx0xmt3E9UQ4+4uBId8N8YEtbaRZkvJ+RxUg6xiIzvodImT+onwiSe74iHOzWguf1BfghgiyCYQ
	KnsZCjA03jZthg2XnOuNpJpiL5PZmvk5fL0aLZ2NRH6WkHIroi4FljYP3otIQQxGJbgKf9E/gux
	xThv+YLEQMYZ97xEC675D+UqGTz6yAH4bdD65gYAsPbnR8tnypy3XhqM41cnqUZ7rItOanftTc2
	jD0NCRXIdXJXBVdtAmzjHCf185GmFRVGV0ln1c3/oahT4V5VTwTh4wMIQ2TBtWyNf2jstq9T8+h
	XVORhyKXm80i4oAg==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173124_146299_FFFDCC83 
X-CRM114-Status: GOOD (  12.08  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-snps-arc@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux on Synopsys ARC Processors <linux-snps-arc.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-snps-arc/>
List-Post: <mailto:linux-snps-arc@lists.infradead.org>
List-Help: <mailto:linux-snps-arc-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-snps-arc>,
 <mailto:linux-snps-arc-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-snps-arc" <linux-snps-arc-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
