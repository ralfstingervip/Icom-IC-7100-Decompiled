; ============================================================================
; Function: sub_FFF32B9E
; Address:  0xFFF32B9E - 0xFFF32C12 (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF32C40 (sub_FFF329EA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EB35: ' MHz'
;   0xFFF9EB3A: '-.---- MHz'
; ============================================================================

sub_FFF32B9E:
  ; XREF IN: 0xFFF32C40(Code_Near_Call)
  FFF32B9E  6E67              pushm   r6-r7
  FFF32BA0  7100F0            add     #-10h, sp, sp
  FFF32BA3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF32BA9  EF26              mov.l   r2, r6
  FFF32BAB  EF17              mov.l   r1, r7
  FFF32BAD  F457              btst    #7, [r5].b
  FFF32BAF  2146              bne.b   loc_FFF32BF5  ; XREF OUT: 0xFFF32BF5:loc_FFF32BF5
  FFF32BB1  05F90901          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF32BB5  6101              cmp     #0, r1
  FFF32BB7  213E              bne.b   loc_FFF32BF5  ; XREF OUT: 0xFFF32BF5:loc_FFF32BF5
  FFF32BB9  EF01              mov.l   sp, r1
  FFF32BBB  6653              mov.l   #5, r3
  FFF32BBD  EF62              mov.l   r6, r2
  FFF32BBF  054B7EFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF32BC3  6040              sub     #4, sp
  FFF32BC5  3C0206            mov.b   #6, 14h+var_12[sp]
  FFF32BC8  F8090104          mov.w   #401h, 14h+var_14[sp]
  FFF32BCC  71020C            add     #14h+var_8, sp, r2
  FFF32BCF  710105            add     #14h+var_F, sp, r1
  FFF32BD2  6614              mov.l   #1, r4
  FFF32BD4  6603              mov.l   #0, r3
  FFF32BD6  056E24FF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF32BDA  6240              add     #4, sp
  FFF32BDC  EF71              mov.l   r7, r1
  FFF32BDE  710208            add     #10h+var_8, sp, r2
  FFF32BE1  6663              mov.l   #6, r3
  FFF32BE3  7F8F              smovf
  FFF32BE5  FB2235EBF9FF      mov.l   #aMhz_0, r2; " MHz"  ; XREF OUT: 0xFFF9EB35:aMhz_0
  FFF32BEB  717106            add     #6, r7, r1
  FFF32BEE  05197FFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF32BF2  3F6706            rtsd    #18h, r6-r7
loc_FFF32BF5:
  ; XREF IN: 0xFFF32BAF(Code_Near_Jump), 0xFFF32BB7(Code_Near_Jump)
  FFF32BF5  FB223AEBF9FF      mov.l   #aMhz_1, r2; "-.---- MHz"  ; XREF OUT: 0xFFF9EB3A:aMhz_1
  FFF32BFB  EF71              mov.l   r7, r1
  FFF32BFD  050A7FFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF32C01  754414            mov.l   #14h, r4
  FFF32C04  75432D            mov.l   #2Dh, r3 ; '-'
  FFF32C07  66B2              mov.l   #0Bh, r2
  FFF32C09  EF71              mov.l   r7, r1
  FFF32C0B  054854FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32C0F  3F6706            rtsd    #18h, r6-r7
