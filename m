Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3486606A31A
	for <linux-snps-arc@archiver.kernel.org>; Wed,  9 Dec 2026 22:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SteM991l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWlPkTTN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bLH+H4yv39gVCfeXd8pvYjSrml3qHJtHXvZ4tbIyLAg=; b=SteM991lUefNgnyoUKNXObjxVL
	cCZbIP3dmk+mykx0F6DRU/bZ2RY4ic6GD0fYkHGOc/ih5B63sQ9t6Qy4Yb0zudr0aHQbbi3Mx03f+
	C7+JRSnY1NVDrmbe+/K8zLu5yc3W73q9ZAiovMRz/BB8H5CIXM3PruzR4+LbYOynGC9rSyRXGCtqn
	DXX9lvZX9Un5n0XCmMFlSdQeNOlfC10vTPsGfKYVzx43KCkD8j+Vb10B19VCtItz6o1ZfftjGXP9u
	B0BCcKRGCDokhLr35uvi+4ZYmKqo6A6b3SZpB39POYuC+1BbiplL5QZIZ8O4E1rnkck4k+csAiZib
	qjH/p34w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQ6H-0000000DO9z-2A1O;
	Wed, 09 Dec 2026 22:25:25 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQ6E-0000000DO9K-2C65
	for linux-snps-arc@lists.infradead.org;
	Wed, 09 Dec 2026 22:25:23 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38190551625so2271212eec.1
        for <linux-snps-arc@lists.infradead.org>; Wed, 09 Dec 2026 14:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855120; x=1797459920; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
        b=uWlPkTTNv8pmpF1FURZN31F9OjNJFOhpKtZMZoxnS0tQA4VxaGtjDCm6VlxR1hsuxh
         c6NWdxmyznnffqj1V/1YHNLtwewXz8q8ZwEFd2L1nqAXEQa+dDzJztmir4A32rXfCbsT
         oR6FVWeI21SIF4NpuYbO9dwl1YuYpTJ4olZ6P5KRElaiQvbLZ2VcD7AZ51R7+1W+CcgM
         H/RrWL93h3JsnTK/geKU1WjlUbiEVhWzQIgwAdgUwCTKqTUuoSNpTvG4u9zx6CrPSPIA
         c5enDIJP3kF6LOW0crL66SsjDZF1LUhDc49LRHOBnhysIcMgAmk9hE/iXQbVRglcOgJR
         mqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855120; x=1797459920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
        b=dLk8ojyKy1ApzGQaQOo4Zy5Fu4XrBK3BO5fC6v8RNKyjYnEk8bJn4XBjk+1pIRBj7i
         uk7QXdWB+WZRt2OuYqmRTsdqVO3ezKUh9rH5L/XEarRadIeD4BXJIUqbge6BnQZS4z/M
         zR0gE8IriWRV0earh0uMB3Caupi5AyDAj9JG9EbsWNRb0R5au2ITKri1ma7akP9NyazN
         UT6Pk4bm8pvyaVv+bIIQZJgjD2QYvqJeVxe6FAVCY+6ApCPCzyeIVoGtiBkspLRRBjqc
         o9TvjwT65kq3eAr1JAIFAChimVe70x/y8PXJKMKHv0RQ/JUfv7cubCUAOMW/j1ZljN8g
         NWAw==
X-Forwarded-Encrypted: i=1; AL+hErH+WQCfGZWIGTOLEAmb1kbN8nRvZQmg9JiHbqxL3V5K+4lsnTd4JqPy3fZOalcnqnVvGra8Wd4CTQ2j7L4aUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH4WWAD4mn0s2jg9XNCxQOPbJG/DIuhi5dreDPqkCa/z+lkMUlw
	zgrgQvlZjoBxptxqBNSI7X1QNk20tDlHHgt9NN9BDtRxdsuYoCnV+tJQ
X-Gm-Gg: AZFdTZeHilU9DBnOzhqjq4YlFHVN4SViaY00sCjMbkvBpqLfVM8OV0J1Hr6miB4CRP2
	Tcy7CjSOZTc7cDlmG02+6JoUQDbafJWMSgse4mcCBNxYvbtyUECaJRVsQJjHmO3jTMjHai7ZdcK
	B8bKLhQuxm7tVnZbDJ1i1ML6EtQwl2v54YjUuHL9jFMS4Sumf0M70Y0rRaAJJpfQ7VTUWN5fejk
	mXqP3OMOiaU92zV40RAT7JyUpF4vlr/7E1wBHo2oYzAR0UVXezKkvAa6/9HNXpDMjOlRVJOS1Jh
	zr13BNCn8pbyF8HCIqS8InWcWBzt0qKTgS8hnlgCOucrXpQRgDWGCrJiJlh2YbSDN6/uXW1jD9q
	j5FUQqYLcbhkrfegmOwrDuq2R8yHOfqgimYh3tSoAgW/dJZYfOHjzODYK2XUAyjYNDRlYY2BwNL
	kkRw/mdeMpdT6QcCA+Rw/d32X1IUcWpc7wJFdrKALehPEWA2Ek0+amPNVrYSy2HBBCjlAoFmeAv
	6fYx+OOzD8vYf22fSy6u/EvZ8s4tqH70XH1Jcv9QxLGzVKZmMGReQJNMbr15rhfsCXfxjRMNrRL
	QEOI35BUlwl9DPqSknEnJ468FwQlmrfqeYzy5ERFfVWGQcTIk+bvPJBR+60yOjfS5opByWpgaqy
	BKpUdvWTaT4iAGdy1Z1+aT3iLH9kMy1J3jnEnxGCi/aigoyeil3KeotJWD9yLOdUPdpZomAsG6f
	C4Xg==
X-Received: by 2002:a05:7300:f585:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389bc565bafmr3679938eec.13.1796855119778;
        Wed, 09 Dec 2026 14:25:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm10702460eec.20.2026.12.09.14.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:25:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-serial@vger.kernel.org
Cc: Vineet Gupta <vgupta@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-snps-arc@lists.infradead.org (open list:SYNOPSYS ARC ARCHITECTURE),
	linux-kernel@vger.kernel.org (open list:TTY LAYER AND SERIAL DRIVERS)
Subject: [PATCH v2] serial: arc_uart: Use platform IRQ helper
Date: Wed,  9 Dec 2026 14:25:17 -0800
Message-ID: <20261209222517.14081-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_142522_566238_8E593E77 
X-CRM114-Status: GOOD (  10.65  )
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

Avoid calling irq_dispose_mapping() by letting the platform_device
machinery handle it. Also enable possibility of handling -EPROBE_DEFER
and other errors. Handle as early as possible to avoid doing unnecessary
work.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v2: rebase
 drivers/tty/serial/arc_uart.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index 55526de22e4a..b25039c0267c 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -30,7 +30,6 @@
 #include <linux/tty_flip.h>
 #include <linux/serial_core.h>
 #include <linux/io.h>
-#include <linux/of_irq.h>
 #include <linux/of_address.h>
 
 /*************************************
@@ -571,13 +570,17 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct arc_uart_port *uart;
 	struct uart_port *port;
 	void __iomem *membase;
-	int dev_id, ret;
+	int dev_id, irq, ret;
 	u32 val;
 
 	/* no device tree device */
 	if (!np)
 		return -ENODEV;
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
 	dev_id = of_alias_get_id(np, "serial");
 	if (dev_id < 0)
 		dev_id = 0;
@@ -609,7 +612,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	}
 	port->membase = membase;
 
-	port->irq = irq_of_parse_and_map(np, 0);
+	port->irq = irq;
 
 	port->dev = &pdev->dev;
 	port->iotype = UPIO_MEM;
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
