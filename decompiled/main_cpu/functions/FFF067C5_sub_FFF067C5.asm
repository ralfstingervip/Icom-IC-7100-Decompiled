; ============================================================================
; Function: sub_FFF067C5
; Address:  0xFFF067C5 - 0xFFF0698B (size=454 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C058 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF05D96 (sub_FFF05D96) [Code_Near_Call]
;   -> 0xFFF24496 (sub_FFF24496) [Code_Near_Call]
;   -> 0xFFF42F41 (sub_FFF42F41) [Code_Near_Call]
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Call]
;   -> 0xFFF244AA (sub_FFF244AA) [Code_Near_Call]
;   -> 0xFFF42F64 (sub_FFF42F64) [Code_Near_Call]
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFF0667A (sub_FFF0667A) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC7EC (sub_FFFFC7EC) [Code_Near_Call]
;   -> 0xFFF05F65 (sub_FFF05F65) [Code_Near_Call]
;   -> 0xFFF06096 (sub_FFF06096) [Code_Near_Call]
;   -> 0xFFF0661A (sub_FFF0661A) [Code_Near_Call]
;   -> 0xFFFFC14C (sub_FFFFC14C) [Code_Near_Call]
;   -> 0xFFFFC83B (sub_FFFFC83B) [Code_Near_Call]
; ============================================================================

sub_FFF067C5:
  ; XREF IN: 0xFFF1C058(Code_Near_Call)
  FFF067C5  7EA6              push.l  r6
  FFF067C7  7100E4            add     #-1Ch, sp, sp
  FFF067CA  6605              mov.l   #0, r5
  FFF067CC  C305              mov.b   r5, 1Ch+var_1C[sp]
  FFF067CE  8105              mov.b   r5, 1Ch+var_18[sp]
  FFF067D0  8205              mov.b   r5, 1Ch+var_14[sp]
  FFF067D2  9185              mov.w   r5, 1Ch+var_10[sp]
  FFF067D4  8405              mov.b   r5, 1Ch+var_C[sp]
  FFF067D6  39C0F5            bsr.w   sub_FFF05D96  ; XREF OUT: 0xFFF05D96:sub_FFF05D96
  FFF067D9  05BDDC01          bsr.a   sub_FFF24496  ; XREF OUT: 0xFFF24496:sub_FFF24496
  FFF067DD  0564C703          bsr.a   sub_FFF42F41  ; XREF OUT: 0xFFF42F41:sub_FFF42F41
  FFF067E1  FB2E000008        mov.l   #SYSTEM_BASE, r2  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF067E6  A92D              mov.l   14h[r2], r5
  FFF067E8  FB6E508208        mov.l   #SCI2_BASE, r6  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF067ED  7BD5              bclr    #1Dh, r5
  FFF067EF  A12D              mov.l   r5, 14h[r2]
  FFF067F1  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFF067F6  3C6200            mov.b   #0, 2[r6]
  FFF067F9  F15260            bset    #2, 60h[r5].b
  FFF067FC  3C6200            mov.b   #0, 2[r6]
  FFF067FF  C5600514          mov.b   5[r6], 1Ch+var_8[sp]
  FFF06803  FD6A03            mvfc    psw, r3
  FFF06806  6605              mov.l   #0, r5
  FFF06808  7D03              btst    #10h, r3
  FFF0680A  13                beq.s   loc_FFF0680D  ; XREF OUT: 0xFFF0680D:loc_FFF0680D
  FFF0680B  6615              mov.l   #1, r5
loc_FFF0680D:
  ; XREF IN: 0xFFF0680A(Code_Near_Jump)
  FFF0680D  8605              mov.b   r5, 1Ch+var_4[sp]
  FFF0680F  7FB8              clrpsw  i
loc_FFF06811:
  ; XREF IN: 0xFFF06816(Code_Near_Jump)
  FFF06811  FD6A05            mvfc    psw, r5
  FFF06814  7D05              btst    #10h, r5
  FFF06816  21FB              bne.b   loc_FFF06811  ; XREF OUT: 0xFFF06811:loc_FFF06811
  FFF06818  B165              movu.b  4[r6], r5
  FFF0681A  FD74C538          tst     #38h, r5 ; '8'
  FFF0681E  2012              beq.b   loc_FFF06830  ; XREF OUT: 0xFFF06830:loc_FFF06830
  FFF06820  B165              movu.b  4[r6], r5
  FFF06822  7625C700          and     #0C7h, r5
  FFF06826  8165              mov.b   r5, 4[r6]
loc_FFF06828:
  ; XREF IN: 0xFFF0682E(Code_Near_Jump)
  FFF06828  B165              movu.b  4[r6], r5
  FFF0682A  FD74C538          tst     #38h, r5 ; '8'
  FFF0682E  21FA              bne.b   loc_FFF06828  ; XREF OUT: 0xFFF06828:loc_FFF06828
loc_FFF06830:
  ; XREF IN: 0xFFF0681E(Code_Near_Jump)
  FFF06830  B605              movu.b  1Ch+var_4[sp], r5
  FFF06832  6105              cmp     #0, r5
  FFF06834  13                beq.s   loc_FFF06837  ; XREF OUT: 0xFFF06837:loc_FFF06837
  FFF06835  7FA8              setpsw  i
loc_FFF06837:
  ; XREF IN: 0xFFF06834(Code_Near_Jump)
  FFF06837  6611              mov.l   #1, r1
  FFF06839  F86400            mov.b   #0, [r6]
  FFF0683C  3C66F2            mov.b   #-0Eh, 6[r6]
  FFF0683F  3C6710            mov.b   #10h, 7[r6]
  FFF06842  3C614F            mov.b   #4Fh, 1[r6] ; 'O'
  FFF06845  05EF580F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFF06849  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0684E  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF06851  F23F1B02          bclr    #7, 21Bh[r3].b
  FFF06855  F23E1B02          bclr    #6, 21Bh[r3].b
  FFF06859  F2381C02          bclr    #0, 21Ch[r3].b
  FFF0685D  F2391C02          bclr    #1, 21Ch[r3].b
loc_FFF06861:
  ; XREF IN: 0xFFF06983(Code_Near_Jump)
  FFF06861  6601              mov.l   #0, r1
  FFF06863  0547DC01          bsr.a   sub_FFF244AA  ; XREF OUT: 0xFFF244AA:sub_FFF244AA
  FFF06867  FB22B9D50000      mov.l   #byte_D5B9, r2  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF0686D  5825              movu.b  [r2], r5
  FFF0686F  6105              cmp     #0, r5
  FFF06871  17                beq.s   loc_FFF06878  ; XREF OUT: 0xFFF06878:loc_FFF06878
  FFF06872  3C0802            mov.b   #2, 1Ch+var_14[sp]
  FFF06875  381101            bra.w   loc_FFF06986  ; XREF OUT: 0xFFF06986:loc_FFF06986
loc_FFF06878:
  ; XREF IN: 0xFFF06871(Code_Near_Jump)
  FFF06878  05ECC603          bsr.a   sub_FFF42F64  ; XREF OUT: 0xFFF42F64:sub_FFF42F64
  FFF0687C  B105              movu.b  1Ch+var_18[sp], r5
  FFF0687E  6105              cmp     #0, r5
  FFF06880  3BFF00            bne.w   loc_FFF0697F  ; XREF OUT: 0xFFF0697F:loc_FFF0697F
  FFF06883  EF01              mov.l   sp, r1
  FFF06885  05A1590F          bsr.a   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFF06889  6101              cmp     #0, r1
  FFF0688B  3BCE00            bne.w   loc_FFF06959  ; XREF OUT: 0xFFF06959:loc_FFF06959
  FFF0688E  5805              movu.b  1Ch+var_1C[sp], r5
  FFF06890  6155              cmp     #5, r5
  FFF06892  201E              beq.b   loc_FFF068B0  ; XREF OUT: 0xFFF068B0:loc_FFF068B0
  FFF06894  6105              cmp     #0, r5
  FFF06896  2020              beq.b   loc_FFF068B6  ; XREF OUT: 0xFFF068B6:loc_FFF068B6
  FFF06898  6115              cmp     #1, r5
  FFF0689A  2034              beq.b   loc_FFF068CE  ; XREF OUT: 0xFFF068CE:loc_FFF068CE
  FFF0689C  6125              cmp     #2, r5
  FFF0689E  2040              beq.b   loc_FFF068DE  ; XREF OUT: 0xFFF068DE:loc_FFF068DE
  FFF068A0  6145              cmp     #4, r5
  FFF068A2  2060              beq.b   loc_FFF06902  ; XREF OUT: 0xFFF06902:loc_FFF06902
  FFF068A4  6135              cmp     #3, r5
  FFF068A6  2068              beq.b   loc_FFF0690E  ; XREF OUT: 0xFFF0690E:loc_FFF0690E
  FFF068A8  6165              cmp     #6, r5
  FFF068AA  3A7E00            beq.w   loc_FFF06928  ; XREF OUT: 0xFFF06928:loc_FFF06928
  FFF068AD  38AC00            bra.w   loc_FFF06959  ; XREF OUT: 0xFFF06959:loc_FFF06959
loc_FFF068B0:
  ; XREF IN: 0xFFF06892(Code_Near_Jump)
  FFF068B0  39CAFD            bsr.w   sub_FFF0667A  ; XREF OUT: 0xFFF0667A:sub_FFF0667A
  FFF068B3  38A600            bra.w   loc_FFF06959  ; XREF OUT: 0xFFF06959:loc_FFF06959
loc_FFF068B6:
  ; XREF IN: 0xFFF06896(Code_Near_Jump)
  FFF068B6  7FB8              clrpsw  i
loc_FFF068B8:
  ; XREF IN: 0xFFF068BD(Code_Near_Jump)
  FFF068B8  FD6A05            mvfc    psw, r5
  FFF068BB  7D05              btst    #10h, r5
  FFF068BD  21FB              bne.b   loc_FFF068B8  ; XREF OUT: 0xFFF068B8:loc_FFF068B8
  FFF068BF  7541AA            mov.l   #-56h, r1
  FFF068C2  05BE590F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF068C6  05265F0F          bsr.a   sub_FFFFC7EC  ; XREF OUT: 0xFFFFC7EC:sub_FFFFC7EC
  FFF068CA  7FA8              setpsw  i
  FFF068CC  2E57              bra.b   loc_FFF06923  ; XREF OUT: 0xFFF06923:loc_FFF06923
loc_FFF068CE:
  ; XREF IN: 0xFFF0689A(Code_Near_Jump)
  FFF068CE  7541AA            mov.l   #-56h, r1
  FFF068D1  05AF590F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF068D5  3990F6            bsr.w   sub_FFF05F65  ; XREF OUT: 0xFFF05F65:sub_FFF05F65
  FFF068D8  6101              cmp     #0, r1
  FFF068DA  2149              bne.b   loc_FFF06923  ; XREF OUT: 0xFFF06923:loc_FFF06923
  FFF068DC  2E3F              bra.b   loc_FFF0691B  ; XREF OUT: 0xFFF0691B:loc_FFF0691B
loc_FFF068DE:
  ; XREF IN: 0xFFF0689E(Code_Near_Jump)
  FFF068DE  7FB8              clrpsw  i
loc_FFF068E0:
  ; XREF IN: 0xFFF068E5(Code_Near_Jump)
  FFF068E0  FD6A03            mvfc    psw, r3
  FFF068E3  7D03              btst    #10h, r3
  FFF068E5  21FB              bne.b   loc_FFF068E0  ; XREF OUT: 0xFFF068E0:loc_FFF068E0
  FFF068E7  7541AA            mov.l   #-56h, r1
  FFF068EA  0596590F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF068EE  39A8F7            bsr.w   sub_FFF06096  ; XREF OUT: 0xFFF06096:sub_FFF06096
  FFF068F1  6101              cmp     #0, r1
  FFF068F3  15                beq.s   loc_FFF068F8  ; XREF OUT: 0xFFF068F8:loc_FFF068F8
  FFF068F4  3C0401            mov.b   #1, 1Ch+var_18[sp]
  FFF068F7  0F                bra.s   loc_FFF068FE  ; XREF OUT: 0xFFF068FE:loc_FFF068FE
loc_FFF068F8:
  ; XREF IN: 0xFFF068F3(Code_Near_Jump)
  FFF068F8  3C0801            mov.b   #1, 1Ch+var_14[sp]
  FFF068FB  F80406            mov.b   #6, 1Ch+var_1C[sp]
loc_FFF068FE:
  ; XREF IN: 0xFFF068F7(Code_Near_Jump)
  FFF068FE  7FA8              setpsw  i
  FFF06900  2E59              bra.b   loc_FFF06959  ; XREF OUT: 0xFFF06959:loc_FFF06959
loc_FFF06902:
  ; XREF IN: 0xFFF068A2(Code_Near_Jump)
  FFF06902  7541AA            mov.l   #-56h, r1
  FFF06905  057B590F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06909  3911FD            bsr.w   sub_FFF0661A  ; XREF OUT: 0xFFF0661A:sub_FFF0661A
  FFF0690C  2E17              bra.b   loc_FFF06923  ; XREF OUT: 0xFFF06923:loc_FFF06923
loc_FFF0690E:
  ; XREF IN: 0xFFF068A6(Code_Near_Jump)
  FFF0690E  7541AA            mov.l   #-56h, r1
  FFF06911  056F590F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06915  3905FD            bsr.w   sub_FFF0661A  ; XREF OUT: 0xFFF0661A:sub_FFF0661A
  FFF06918  6111              cmp     #1, r1
  FFF0691A  19                bne.s   loc_FFF06923  ; XREF OUT: 0xFFF06923:loc_FFF06923
loc_FFF0691B:
  ; XREF IN: 0xFFF068DC(Code_Near_Jump)
  FFF0691B  3C0801            mov.b   #1, 1Ch+var_14[sp]
  FFF0691E  F80406            mov.b   #6, 1Ch+var_1C[sp]
  FFF06921  2E38              bra.b   loc_FFF06959  ; XREF OUT: 0xFFF06959:loc_FFF06959
loc_FFF06923:
  ; XREF IN: 0xFFF068CC(Code_Near_Jump), 0xFFF068DA(Code_Near_Jump), 0xFFF0690C(Code_Near_Jump), 0xFFF0691A(Code_Near_Jump)
  FFF06923  3C0401            mov.b   #1, 1Ch+var_18[sp]
  FFF06926  2E33              bra.b   loc_FFF06959  ; XREF OUT: 0xFFF06959:loc_FFF06959
loc_FFF06928:
  ; XREF IN: 0xFFF068AA(Code_Near_Jump)
  FFF06928  7541AA            mov.l   #-56h, r1
  FFF0692B  0555590F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0692F  FB1AD007          mov.l   #7D0h, r1
  FFF06933  0501580F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFF06937  7FB8              clrpsw  i
loc_FFF06939:
  ; XREF IN: 0xFFF0693E(Code_Near_Jump)
  FFF06939  FD6A05            mvfc    psw, r5
  FFF0693C  7D05              btst    #10h, r5
  FFF0693E  21FB              bne.b   loc_FFF06939  ; XREF OUT: 0xFFF06939:loc_FFF06939
  FFF06940  FB2E000008        mov.l   #SYSTEM_BASE, r2  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF06945  FA291440FFA5      mov.w   #-5A01h, 8028h[r2]
  FFF0694B  FA291440FE5A      mov.w   #5AFEh, 8028h[r2]
  FFF06951  FA2915405F5A      mov.w   #5A5Fh, 802Ah[r2]
loc_FFF06957:
  ; XREF IN: 0xFFF06957(Code_Near_Jump)
  FFF06957  2E00              bra.b   loc_FFF06957  ; XREF OUT: 0xFFF06957:loc_FFF06957
loc_FFF06959:
  ; XREF IN: 0xFFF0688B(Code_Near_Jump), 0xFFF068AD(Code_Near_Jump), 0xFFF068B3(Code_Near_Jump), 0xFFF06900(Code_Near_Jump), 0xFFF06921(Code_Near_Jump), 0xFFF06926(Code_Near_Jump)
  FFF06959  754164            mov.l   #64h, r1 ; 'd'
  FFF0695C  05F0570F          bsr.a   sub_FFFFC14C  ; XREF OUT: 0xFFFFC14C:sub_FFFFC14C
  FFF06960  B985              movu.w  1Ch+var_10[sp], r5
  FFF06962  6215              add     #1, r5
  FFF06964  9185              mov.w   r5, 1Ch+var_10[sp]
  FFF06966  5F55              movu.w  r5, r5
  FFF06968  76050429          cmp     #2904h, r5
  FFF0696C  2113              bne.b   loc_FFF0697F  ; XREF OUT: 0xFFF0697F:loc_FFF0697F
  FFF0696E  B401              movu.b  1Ch+var_C[sp], r1
  FFF06970  3D0600            mov.w   #0, 1Ch+var_10[sp]
  FFF06973  7E01              not     r1
  FFF06975  76218000          and     #80h, r1
  FFF06979  8401              mov.b   r1, 1Ch+var_C[sp]
  FFF0697B  05C05E0F          bsr.a   sub_FFFFC83B  ; XREF OUT: 0xFFFFC83B:sub_FFFFC83B
loc_FFF0697F:
  ; XREF IN: 0xFFF06880(Code_Near_Jump), 0xFFF0696C(Code_Near_Jump)
  FFF0697F  5805              movu.b  1Ch+var_1C[sp], r5
  FFF06981  6165              cmp     #6, r5
  FFF06983  3BDEFE            bne.w   loc_FFF06861  ; XREF OUT: 0xFFF06861:loc_FFF06861
loc_FFF06986:
  ; XREF IN: 0xFFF06875(Code_Near_Jump)
  FFF06986  B201              movu.b  1Ch+var_14[sp], r1
  FFF06988  3F6608            rtsd    #20h, r6-r6
