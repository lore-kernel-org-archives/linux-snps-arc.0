Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A812606A31A
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTxc6MXO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uffclalc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SnO8mxu8AOd/ruTV6wKNHbZsfIOX/7BPOhaokBBWizM=; b=KTxc6MXOgXqRd+t3j70pqz5QWi
	R4Z4vJMfLNWzmWOZm/LowRFjuG+7dLOzL43fkVVbbpHo3A104ASBs59FW3f52QHIARbIlBeLaItzr
	pwzZ85klcWjHboWJ6Ml90nSYi2KLbFqkpm/A7ze1WRjd+tRzLtQSEuMgDrO6CgeNnIcNTv3m4rPfe
	dXMYQQf+IMoxijvRElY56miGOIa63OhW0LRoQ9tERsKb6T7hIhNJcr4SdFHYGJu6hsXuXnsdqTkvL
	Y/wai4O/67gC1ZJIlyZ81u+4dCKRJcJ0VTTH9sGvRqncPyS9no3mdthSZnkuUcO3QdkBvVmK4OJTi
	MlOK+wIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgO-0000000EHSW-417c;
	Thu, 24 Dec 2026 01:31:53 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfu-0000000EH19-0Rue
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:24 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-721abbc688fso825596eaf.3
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=Uffclalcae2Fk3wIbiN98L3RLgCaIySRyYOaCkwdJuR5Er0YbewsXXA3c5in+AYBxM
         V2bZCOOH1N4jGBujbFQJIVezkUDF7MRTbYsPc7N03xogcFfoxTJP/LcKB1kZjfxoyNzT
         exIvyTe9vAWVCXasFLjsviLzQrpP2rSsTAz03ugrO+3p9g+v/yq5WTfSoaYCCOg/o74I
         M042GnDizZVW8tjj7QstMxJmuriEbmn13LZVYIqAbMeiH55E4q2kdkEED9evY/7hL2l/
         WndKeATZfcwtuY0XANW8N9OSzCqEHxI1jCY+GEvoPHtWN570v/hd8efyiOPPCn5slSR8
         CF3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=EY/BGnIdTLV2F8fC7NSaqrjelvJt3VtL/84qJmerBnytKAUbxTUqbVAri5VjvDEck1
         ovKJNcxIKaN9wPTAzdOWdfQsPa7XCYK0z70ALXB+NVxIKN8M8SbZ/DSo1eQZ0rrMzu9H
         dcn59VS2Co+s0fSIDueZwU34jKvTIBG/oSYgrgv06rl9S2VMjd3S9owQEjVVlL4YgAzz
         6TLG4Q433GCQuuV0OF8a9FAo01s1ZR6mfUT9A0tjJhZ15pFIdE8oaPrvt+3mnATxPFpj
         uL3VHI265qyx4D0vtf0kaqAafvAq1dvp1wRUuO13c5cEAjmbSpiKvKqU8fPkWNZb+Mdu
         733g==
X-Forwarded-Encrypted: i=1; AL+hErHWakhRu8iOx8oGyhSPa752V6p8zO9iA9PwiFFoPJnxB4MUDmT6vlyc4Tg+CGxv4HITzOQvX+UhEtEOl9L2DQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG2f/y958UrudMHtbLNJ0OOY2/42CjfkDS8X8kzVkzMFxg6phKd
	jgOiVWhnORNZdwTfl4SRxBqFl6ZBgiUd5nAGznBHys4VOll8Efwlzm/Y
X-Gm-Gg: AZFdTZeSnjoIqe60omgPXVvqWUkPZOlM8pelIa2wJjhYVh6fqAu5iPwuKETcA5tojze
	2bw70cehFvDMEqZQk7I2WzYFy9SVBMkmlauMsux7RovWMyS+ykV8uHjkLK+M2L9p8xdXYLF35sZ
	wNjHhndXlGMuoFQHT6frEpmZoUwgpkPdDUrEZAJKUAso6pE9SOxJrJiGso6R4/Ioh+V4Tk6ylaE
	wxhCPXhfBPaRvQ3xrLYn7sIsgQZOt11fRt0aVw2RUxGNbTuDZ1cyeNbWxGb+cxB5vFOasey0AjG
	06Hq4adPfWeM2mdnTkKp66B0YlxFkXv65UicoYbFgZapaG+z9AUy/biWRp7x8nAhGLvq9lDC8z6
	xqPPaQiNfGg0QTVNJ6nQBVUdOLKTmqPupqGVeTRiF0gAjVdwIAlPWlTcTT18URtDX3uKd4lms6G
	WVOVMIsY36OEPgNktkirs5XzbyU/Ni93GsnpxMDvZ95ps34Xf1dVgoVXzZ0pdYHBnLRIjiVVL0P
	crfjdV25QWWYaZIIW+7QU5xwaY8rQGho/g4ET5y1hW4HUu2Rgu6Ps9wGDbT97Kug4/wBBSrzUEx
	uOk2jZmHxIOnQb01rjqgaEf63svBow+tGeVSr8EcQhIAnNfaPudCf6C1ZJ6DIUfFN4WCYggXFTu
	TcRngWHrWAerqYIfr2Mr2AwMWEY4hVw84tDEN765uJfvP20YrJLZGErih9UlSqwlaCzI7SomF/t
	gVoENk9YR5KglEyFH72DjMgTU4HW3PBozcNg==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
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
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173122_254686_DACEBF81 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
