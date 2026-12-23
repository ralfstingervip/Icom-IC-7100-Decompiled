; ============================================================================
; Function: sub_FFF37194
; Address:  0xFFF37194 - 0xFFF37248 (size=180 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1F8BD (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF37279 (sub_FFF37277) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF56FB6 (sub_FFF56FB6) [Code_Near_Call]
;   -> 0xFFF566B6 (sub_FFF566B6) [Code_Near_Call]
;   -> 0xFFF5308B (sub_FFF5308B) [Code_Near_Call]
;   -> 0xFFF5358B (sub_FFF5358B) [Code_Near_Call]
;   -> 0xFFF4C605 (sub_FFF4C605) [Code_Near_Call]
;   -> 0xFFF4BFFE (sub_FFF4BFFE) [Code_Near_Call]
;   -> 0xFFF4B548 (sub_FFF4B548) [Code_Near_Call]
;   -> 0xFFF540EE (sub_FFF540EE) [Code_Near_Call]
;   -> 0xFFF53B67 (sub_FFF53B67) [Code_Near_Call]
;   -> 0xFFF52546 (sub_FFF52546) [Code_Near_Call]
;   -> 0xFFF510FC (sub_FFF510FC) [Code_Near_Call]
;   -> 0xFFF4C753 (sub_FFF4C753) [Code_Near_Call]
;   -> 0xFFF4C682 (sub_FFF4C682) [Code_Near_Call]
;   -> 0xFFF55871 (sub_FFF55871) [Code_Near_Call]
;   -> 0xFFF5585A (sub_FFF5585A) [Code_Near_Call]
; ============================================================================

sub_FFF37194:
  ; XREF IN: 0xFFF1F8BD(Code_Near_Call), 0xFFF37279(Code_Near_Call)
  FFF37194  7EA6              push.l  r6
  FFF37196  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3719C  B95C              movu.w  0Ah[r5], r4
  FFF3719E  6606              mov.l   #0, r6
  FFF371A0  755424            cmp     #24h, r4 ; '$'
  FFF371A3  2A05              bgt.b   loc_FFF371A8  ; XREF OUT: 0xFFF371A8:loc_FFF371A8
  FFF371A5  388D00            bra.w   loc_FFF37232  ; XREF OUT: 0xFFF37232:loc_FFF37232
loc_FFF371A8:
  ; XREF IN: 0xFFF371A3(Code_Near_Jump)
  FFF371A8  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF371AE  5835              movu.b  [r3], r5
  FFF371B0  7155E3            add     #-1Dh, r5, r5
  FFF371B3  755511            cmp     #11h, r5
  FFF371B6  2505              bleu.b  loc_FFF371BB  ; XREF OUT: 0xFFF371BB:loc_FFF371BB
  FFF371B8  388B00            bra.w   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
loc_FFF371BB:
  ; XREF IN: 0xFFF371B6(Code_Near_Jump)
  FFF371BB  FBE246FCF9FF      mov.l   #unk_FFF9FC46, r14  ; XREF OUT: 0xFFF9FC46:unk_FFF9FC46
  FFF371C1  FE45EE            mov.b   [r5, r14], r14
  FFF371C4  7F4E              bra.l   r14
  FFF371C6  05F0FD01          bsr.a   sub_FFF56FB6  ; XREF OUT: 0xFFF56FB6:sub_FFF56FB6
  FFF371CA  05ECF401          bsr.a   sub_FFF566B6  ; XREF OUT: 0xFFF566B6:sub_FFF566B6
  FFF371CE  2E60              bra.b   loc_FFF3722E  ; XREF OUT: 0xFFF3722E:loc_FFF3722E
  FFF371D0  05BBBE01          bsr.a   sub_FFF5308B  ; XREF OUT: 0xFFF5308B:sub_FFF5308B
  FFF371D4  EF16              mov.l   r1, r6
  FFF371D6  6101              cmp     #0, r1
  FFF371D8  206B              beq.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF371DA  05B1C301          bsr.a   sub_FFF5358B  ; XREF OUT: 0xFFF5358B:sub_FFF5358B
  FFF371DE  2E65              bra.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF371E0  05255401          bsr.a   sub_FFF4C605  ; XREF OUT: 0xFFF4C605:sub_FFF4C605
  FFF371E4  051A4E01          bsr.a   sub_FFF4BFFE  ; XREF OUT: 0xFFF4BFFE:sub_FFF4BFFE
  FFF371E8  2E46              bra.b   loc_FFF3722E  ; XREF OUT: 0xFFF3722E:loc_FFF3722E
  FFF371EA  055E4301          bsr.a   sub_FFF4B548  ; XREF OUT: 0xFFF4B548:sub_FFF4B548
  FFF371EE  2E40              bra.b   loc_FFF3722E  ; XREF OUT: 0xFFF3722E:loc_FFF3722E
  FFF371F0  66C6              mov.l   #0Ch, r6
  FFF371F2  2E51              bra.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF371F4  66D6              mov.l   #0Dh, r6
  FFF371F6  2E4D              bra.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF371F8  66E6              mov.l   #0Eh, r6
  FFF371FA  2E49              bra.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF371FC  05F2CE01          bsr.a   sub_FFF540EE  ; XREF OUT: 0xFFF540EE:sub_FFF540EE
  FFF37200  0567C901          bsr.a   sub_FFF53B67  ; XREF OUT: 0xFFF53B67:sub_FFF53B67
  FFF37204  2E2A              bra.b   loc_FFF3722E  ; XREF OUT: 0xFFF3722E:loc_FFF3722E
  FFF37206  0540B301          bsr.a   sub_FFF52546  ; XREF OUT: 0xFFF52546:sub_FFF52546
  FFF3720A  05F29E01          bsr.a   sub_FFF510FC  ; XREF OUT: 0xFFF510FC:sub_FFF510FC
  FFF3720E  2E20              bra.b   loc_FFF3722E  ; XREF OUT: 0xFFF3722E:loc_FFF3722E
  FFF37210  75549E            cmp     #-62h, r4
  FFF37213  2130              bne.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF37215  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF3721B  5C51              movu.w  [r5], r1
  FFF3721D  05365501          bsr.a   sub_FFF4C753  ; XREF OUT: 0xFFF4C753:sub_FFF4C753
  FFF37221  05615401          bsr.a   sub_FFF4C682  ; XREF OUT: 0xFFF4C682:sub_FFF4C682
  FFF37225  09                bra.s   loc_FFF3722E  ; XREF OUT: 0xFFF3722E:loc_FFF3722E
  FFF37226  054BE601          bsr.a   sub_FFF55871  ; XREF OUT: 0xFFF55871:sub_FFF55871
  FFF3722A  0530E601          bsr.a   sub_FFF5585A  ; XREF OUT: 0xFFF5585A:sub_FFF5585A
loc_FFF3722E:
  ; XREF IN: 0xFFF371CE(Code_Near_Jump), 0xFFF371E8(Code_Near_Jump), 0xFFF371EE(Code_Near_Jump), 0xFFF37204(Code_Near_Jump), 0xFFF3720E(Code_Near_Jump), 0xFFF37225(Code_Near_Jump)
  FFF3722E  EF16              mov.l   r1, r6
  FFF37230  2E13              bra.b   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
loc_FFF37232:
  ; XREF IN: 0xFFF371A5(Code_Near_Jump)
  FFF37232  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF37238  5A45B105          movu.b  5B1h[r4], r5
  FFF3723C  6616              mov.l   #1, r6
  FFF3723E  6105              cmp     #0, r5
  FFF37240  13                beq.s   loc_FFF37243  ; XREF OUT: 0xFFF37243:loc_FFF37243
  FFF37241  6626              mov.l   #2, r6
loc_FFF37243:
  ; XREF IN: 0xFFF371B8(Code_Near_Jump), 0xFFF371D8(Code_Near_Jump), 0xFFF371DE(Code_Near_Jump), 0xFFF371F2(Code_Near_Jump), 0xFFF371F6(Code_Near_Jump), 0xFFF371FA(Code_Near_Jump), 0xFFF37213(Code_Near_Jump), 0xFFF37230(Code_Near_Jump), ... (+1)
  FFF37243  EF61              mov.l   r6, r1
  FFF37245  3F6601            rtsd    #4, r6-r6
