; ============================================================================
; Function: sub_FFF67337
; Address:  0xFFF67337 - 0xFFF67380 (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67510 (sub_FFF67380) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF669EB (sub_FFF669EB) [Code_Near_Call]
;   -> 0xFFF65E6F (sub_FFF65E6F) [Code_Near_Call]
;   -> 0xFFF68BD5 (sub_FFF68BD5) [Code_Near_Call]
;   -> 0xFFF63047 (sub_FFF63047) [Code_Near_Call]
;   -> 0xFFF6690C (sub_FFF6690C) [Code_Near_Call]
; ============================================================================

sub_FFF67337:
  ; XREF IN: 0xFFF67510(Code_Near_Call)
  FFF67337  6E67              pushm   r6-r7
  FFF67339  FB72D01A0100      mov.l   #byte_11AD0, r7  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF6733F  5875              movu.b  [r7], r5
  FFF67341  EF16              mov.l   r1, r6
  FFF67343  6105              cmp     #0, r5
  FFF67345  2034              beq.b   loc_FFF67379  ; XREF OUT: 0xFFF67379:loc_FFF67379
  FFF67347  05E2BDFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6734B  6101              cmp     #0, r1
  FFF6734D  2A2E              bgt.b   loc_FFF6737B  ; XREF OUT: 0xFFF6737B:loc_FFF6737B
  FFF6734F  B0F9              movu.b  3[r7], r1
  FFF67351  399AF6            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF67354  711600            add     #0, r1, r6
  FFF67357  2016              beq.b   loc_FFF6736D  ; XREF OUT: 0xFFF6736D:loc_FFF6736D
  FFF67359  FB12F41A0100      mov.l   #byte_11AF4, r1  ; XREF OUT: 0x00011AF4:byte_11AF4
  FFF6735F  EF62              mov.l   r6, r2
  FFF67361  390EEB            bsr.w   sub_FFF65E6F  ; XREF OUT: 0xFFF65E6F:sub_FFF65E6F
  FFF67364  B06D              movu.b  1[r6], r5
  FFF67366  6125              cmp     #2, r5
  FFF67368  1D                bne.s   loc_FFF6736D  ; XREF OUT: 0xFFF6736D:loc_FFF6736D
  FFF67369  056C1800          bsr.a   sub_FFF68BD5  ; XREF OUT: 0xFFF68BD5:sub_FFF68BD5
loc_FFF6736D:
  ; XREF IN: 0xFFF67357(Code_Near_Jump), 0xFFF67368(Code_Near_Jump)
  FFF6736D  05DABCFF          bsr.a   sub_FFF63047  ; XREF OUT: 0xFFF63047:sub_FFF63047
  FFF67371  B0F9              movu.b  3[r7], r1
  FFF67373  F87400            mov.b   #0, [r7]
  FFF67376  3996F5            bsr.w   sub_FFF6690C  ; XREF OUT: 0xFFF6690C:sub_FFF6690C
loc_FFF67379:
  ; XREF IN: 0xFFF67345(Code_Near_Jump)
  FFF67379  6606              mov.l   #0, r6
loc_FFF6737B:
  ; XREF IN: 0xFFF6734D(Code_Near_Jump)
  FFF6737B  5B61              movu.b  r6, r1
  FFF6737D  3F6702            rtsd    #8, r6-r7
