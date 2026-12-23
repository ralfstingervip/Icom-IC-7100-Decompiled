; ============================================================================
; Function: sub_FFF537EE
; Address:  0xFFF537EE - 0xFFF5394C (size=350 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53645 (sub_FFF5363A) [Code_Near_Call]
; Callees (17):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF53F5F (sub_FFF53F5F) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5AF5B (sub_FFF5AF5B) [Code_Near_Call]
;   -> 0xFFF5AF1B (sub_FFF5AF1B) [Code_Near_Call]
;   -> 0xFFF54024 (sub_FFF54024) [Code_Near_Call]
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Call]
;   -> 0xFFF4D2AB (sub_FFF4D2AB) [Code_Near_Call]
;   -> 0xFFF4D2B3 (sub_FFF4D2B3) [Code_Near_Call]
;   -> 0xFFF53630 (sub_FFF53630) [Code_Near_Call]
;   -> 0xFFF4F836 (sub_FFF4F836) [Code_Near_Call]
;   -> 0xFFF4F7D5 (sub_FFF4F7D5) [Code_Near_Call]
;   -> 0xFFF5683D (sub_FFF5683D) [Code_Near_Call]
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Call]
;   -> 0xFFF533B5 (sub_FFF533B5) [Code_Near_Call]
;   -> 0xFFF5AEB1 (sub_FFF5AEB1) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF537EE:
  ; XREF IN: 0xFFF53645(Code_Near_Call)
  FFF537EE  6E6A              pushm   r6-r10
  FFF537F0  FBA2ECEB0000      mov.l   #byte_EBEC, r10  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF537F6  58A5              movu.b  [r10], r5
  FFF537F8  FB6265F10000      mov.l   #byte_F165, r6  ; XREF OUT: 0x0000F165:byte_F165
  FFF537FE  6608              mov.l   #0, r8
  FFF53800  6105              cmp     #0, r5
  FFF53802  200C              beq.b   loc_FFF5380E  ; XREF OUT: 0xFFF5380E:loc_FFF5380E
  FFF53804  5AA59305          movu.b  593h[r10], r5
  FFF53808  6215              add     #1, r5
  FFF5380A  CBA59305          mov.b   r5, 593h[r10]
loc_FFF5380E:
  ; XREF IN: 0xFFF53802(Code_Near_Jump)
  FFF5380E  5AA49305          movu.b  593h[r10], r4
  FFF53812  714501            add     #1, r4, r5
  FFF53815  7555C8            cmp     #-38h, r5
  FFF53818  2227              bgeu.b  loc_FFF5383F  ; XREF OUT: 0xFFF5383F:loc_FFF5383F
  FFF5381A  FB2244CF0000      mov.l   #byte_CF44, r2  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53820  4B42              add     r4, r2
  FFF53822  712401            add     #1, r2, r4
  FFF53825  7543C8            mov.l   #-38h, r3
  FFF53828  4353              sub     r5, r3
  FFF5382A  4724              cmp     r2, r4
  FFF5382C  2A08              bgt.b   loc_FFF53834  ; XREF OUT: 0xFFF53834:loc_FFF53834
  FFF5382E  EF41              mov.l   r4, r1
  FFF53830  7F8F              smovf
  FFF53832  2E0D              bra.b   loc_FFF5383F  ; XREF OUT: 0xFFF5383F:loc_FFF5383F
loc_FFF53834:
  ; XREF IN: 0xFFF5382C(Code_Near_Jump)
  FFF53834  FF2143            add     r4, r3, r1
  FFF53837  4B32              add     r3, r2
  FFF53839  6011              sub     #1, r1
  FFF5383B  6012              sub     #1, r2
  FFF5383D  7F8B              smovb
loc_FFF5383F:
  ; XREF IN: 0xFFF53818(Code_Near_Jump), 0xFFF53832(Code_Near_Jump)
  FFF5383F  6607              mov.l   #0, r7
  FFF53841  FB9244CF0000      mov.l   #byte_CF44, r9  ; XREF OUT: 0x0000CF44:byte_CF44
loc_FFF53847:
  ; XREF IN: 0xFFF5386E(Code_Near_Jump)
  FFF53847  5865              movu.b  [r6], r5
  FFF53849  6105              cmp     #0, r5
  FFF5384B  201A              beq.b   loc_FFF53865  ; XREF OUT: 0xFFF53865:loc_FFF53865
  FFF5384D  6608              mov.l   #0, r8
  FFF5384F  EF82              mov.l   r8, r2
loc_FFF53851:
  ; XREF IN: 0xFFF53863(Code_Near_Jump)
  FFF53851  EF61              mov.l   r6, r1
  FFF53853  053672FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF53857  6101              cmp     #0, r1
  FFF53859  2117              bne.b   loc_FFF53870  ; XREF OUT: 0xFFF53870:loc_FFF53870
  FFF5385B  6218              add     #1, r8
  FFF5385D  5B88              movu.b  r8, r8
  FFF5385F  EF82              mov.l   r8, r2
  FFF53861  6188              cmp     #8, r8
  FFF53863  29EE              blt.b   loc_FFF53851  ; XREF OUT: 0xFFF53851:loc_FFF53851
loc_FFF53865:
  ; XREF IN: 0xFFF5384B(Code_Near_Jump)
  FFF53865  6217              add     #1, r7
  FFF53867  5B77              movu.b  r7, r7
  FFF53869  6216              add     #1, r6
  FFF5386B  755719            cmp     #19h, r7
  FFF5386E  23D9              bltu.b  loc_FFF53847  ; XREF OUT: 0xFFF53847:loc_FFF53847
loc_FFF53870:
  ; XREF IN: 0xFFF53859(Code_Near_Jump)
  FFF53870  6C37              shll    #3, r7
  FFF53872  5AA59305          movu.b  593h[r10], r5
  FFF53876  4B87              add     r8, r7
  FFF53878  FE0597            mov.b   r7, [r5, r9]
  FFF5387B  39E406            bsr.w   sub_FFF53F5F  ; XREF OUT: 0xFFF53F5F:sub_FFF53F5F
  FFF5387E  5AA59305          movu.b  593h[r10], r5
  FFF53882  FB1265F10000      mov.l   #byte_F165, r1  ; XREF OUT: 0x0000F165:byte_F165
  FFF53888  FEC592            movu.b  [r5, r9], r2
  FFF5388B  6603              mov.l   #0, r3
  FFF5388D  051372FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF53891  05CA7600          bsr.a   sub_FFF5AF5B  ; XREF OUT: 0xFFF5AF5B:sub_FFF5AF5B
  FFF53895  05867600          bsr.a   sub_FFF5AF1B  ; XREF OUT: 0xFFF5AF1B:sub_FFF5AF1B
  FFF53899  5AA29305          movu.b  593h[r10], r2
  FFF5389D  FB12C0F10000      mov.l   #byte_F1C0, r1  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF538A3  398107            bsr.w   sub_FFF54024  ; XREF OUT: 0xFFF54024:sub_FFF54024
  FFF538A6  392007            bsr.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
  FFF538A9  5AA29305          movu.b  593h[r10], r2
  FFF538AD  7541FF            mov.l   #-1, r1
  FFF538B0  05FB99FF          bsr.a   sub_FFF4D2AB  ; XREF OUT: 0xFFF4D2AB:sub_FFF4D2AB
  FFF538B4  5AA29305          movu.b  593h[r10], r2
  FFF538B8  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF538BE  6623              mov.l   #2, r3
  FFF538C0  05F399FF          bsr.a   sub_FFF4D2B3  ; XREF OUT: 0xFFF4D2B3:sub_FFF4D2B3
  FFF538C4  5AA5F405          movu.b  5F4h[r10], r5
  FFF538C8  6135              cmp     #3, r5
  FFF538CA  2010              beq.b   loc_FFF538DA  ; XREF OUT: 0xFFF538DA:loc_FFF538DA
  FFF538CC  6145              cmp     #4, r5
  FFF538CE  2048              beq.b   loc_FFF53916  ; XREF OUT: 0xFFF53916:loc_FFF53916
  FFF538D0  6155              cmp     #5, r5
  FFF538D2  2049              beq.b   loc_FFF5391B  ; XREF OUT: 0xFFF5391B:loc_FFF5391B
  FFF538D4  6165              cmp     #6, r5
  FFF538D6  2052              beq.b   loc_FFF53928  ; XREF OUT: 0xFFF53928:loc_FFF53928
  FFF538D8  2E5D              bra.b   loc_FFF53935  ; XREF OUT: 0xFFF53935:loc_FFF53935
loc_FFF538DA:
  ; XREF IN: 0xFFF538CA(Code_Near_Jump)
  FFF538DA  3956FD            bsr.w   sub_FFF53630  ; XREF OUT: 0xFFF53630:sub_FFF53630
  FFF538DD  0559BFFF          bsr.a   sub_FFF4F836  ; XREF OUT: 0xFFF4F836:sub_FFF4F836
  FFF538E1  FB421DD60000      mov.l   #byte_D61D, r4  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF538E7  594548            movu.b  48h[r4], r5
  FFF538EA  7635F000          or      #0F0h, r5
  FFF538EE  C74548            mov.b   r5, 48h[r4]
  FFF538F1  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF538F7  7544FF            mov.l   #-1, r4
  FFF538FA  C354              mov.b   r4, [r5]
  FFF538FC  FB522FD60000      mov.l   #byte_D62F, r5  ; XREF OUT: 0x0000D62F:byte_D62F
  FFF53902  C354              mov.b   r4, [r5]
  FFF53904  FB5241D60000      mov.l   #byte_D641, r5  ; XREF OUT: 0x0000D641:byte_D641
  FFF5390A  C354              mov.b   r4, [r5]
  FFF5390C  FB5253D60000      mov.l   #byte_D653, r5  ; XREF OUT: 0x0000D653:byte_D653
  FFF53912  C354              mov.b   r4, [r5]
  FFF53914  2E33              bra.b   loc_FFF53947  ; XREF OUT: 0xFFF53947:loc_FFF53947
loc_FFF53916:
  ; XREF IN: 0xFFF538CE(Code_Near_Jump)
  FFF53916  391AFD            bsr.w   sub_FFF53630  ; XREF OUT: 0xFFF53630:sub_FFF53630
  FFF53919  2E2E              bra.b   loc_FFF53947  ; XREF OUT: 0xFFF53947:loc_FFF53947
loc_FFF5391B:
  ; XREF IN: 0xFFF538D2(Code_Near_Jump)
  FFF5391B  3915FD            bsr.w   sub_FFF53630  ; XREF OUT: 0xFFF53630:sub_FFF53630
  FFF5391E  05B7BEFF          bsr.a   sub_FFF4F7D5  ; XREF OUT: 0xFFF4F7D5:sub_FFF4F7D5
  FFF53922  051B2F00          bsr.a   sub_FFF5683D  ; XREF OUT: 0xFFF5683D:sub_FFF5683D
  FFF53926  2E21              bra.b   loc_FFF53947  ; XREF OUT: 0xFFF53947:loc_FFF53947
loc_FFF53928:
  ; XREF IN: 0xFFF538D6(Code_Near_Jump)
  FFF53928  3908FD            bsr.w   sub_FFF53630  ; XREF OUT: 0xFFF53630:sub_FFF53630
  FFF5392B  05EBBFFF          bsr.a   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
  FFF5392F  0586FAFF          bsr.a   sub_FFF533B5  ; XREF OUT: 0xFFF533B5:sub_FFF533B5
  FFF53933  2E14              bra.b   loc_FFF53947  ; XREF OUT: 0xFFF53947:loc_FFF53947
loc_FFF53935:
  ; XREF IN: 0xFFF538D8(Code_Near_Jump)
  FFF53935  5AA59305          movu.b  593h[r10], r5
  FFF53939  FEC591            movu.b  [r5, r9], r1
  FFF5393C  05757500          bsr.a   sub_FFF5AEB1  ; XREF OUT: 0xFFF5AEB1:sub_FFF5AEB1
  FFF53940  6101              cmp     #0, r1
  FFF53942  1D                bne.s   loc_FFF53947  ; XREF OUT: 0xFFF53947:loc_FFF53947
  FFF53943  052C86FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF53947:
  ; XREF IN: 0xFFF53914(Code_Near_Jump), 0xFFF53919(Code_Near_Jump), 0xFFF53926(Code_Near_Jump), 0xFFF53933(Code_Near_Jump), 0xFFF53942(Code_Near_Jump)
  FFF53947  6631              mov.l   #3, r1
  FFF53949  3F6A05            rtsd    #14h, r6-r10
