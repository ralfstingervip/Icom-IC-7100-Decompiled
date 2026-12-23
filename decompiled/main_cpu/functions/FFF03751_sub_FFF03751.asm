; ============================================================================
; Function: sub_FFF03751
; Address:  0xFFF03751 - 0xFFF03794 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF09CA7 (sub_FFF09C87) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B3FF (sub_FFF1B3FF) [Code_Near_Call]
;   -> 0xFFF039D9 (sub_FFF039D9) [Code_Near_Call]
; ============================================================================

sub_FFF03751:
  ; XREF IN: 0xFFF09CA7(Code_Near_Call)
  FFF03751  7EA6              push.l  r6
  FFF03753  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03759  B1C5              movu.b  6[r4], r5
  FFF0375B  5F11              movu.w  r1, r1
  FFF0375D  6616              mov.l   #1, r6
  FFF0375F  6105              cmp     #0, r5
  FFF03761  212E              bne.b   loc_FFF0378F  ; XREF OUT: 0xFFF0378F:loc_FFF0378F
  FFF03763  6101              cmp     #0, r1
  FFF03765  1C                bne.s   loc_FFF03769  ; XREF OUT: 0xFFF03769:loc_FFF03769
  FFF03766  3C4E00            mov.b   #0, 0Eh[r4]
loc_FFF03769:
  ; XREF IN: 0xFFF03765(Code_Near_Jump)
  FFF03769  FB52122C0000      mov.l   #byte_2C12, r5  ; XREF OUT: 0x00002C12:byte_2C12
  FFF0376F  7EA5              push.l  r5
  FFF03771  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03777  FB223482F8FF      mov.l   #unk_FFF88234, r2  ; XREF OUT: 0xFFF88234:unk_FFF88234
  FFF0377D  66B3              mov.l   #0Bh, r3
  FFF0377F  05807C01          bsr.a   sub_FFF1B3FF  ; XREF OUT: 0xFFF1B3FF:sub_FFF1B3FF
  FFF03783  6240              add     #4, sp
  FFF03785  EF16              mov.l   r1, r6
  FFF03787  5B11              movu.b  r1, r1
  FFF03789  6101              cmp     #0, r1
  FFF0378B  1C                bne.s   loc_FFF0378F  ; XREF OUT: 0xFFF0378F:loc_FFF0378F
  FFF0378C  394D02            bsr.w   sub_FFF039D9  ; XREF OUT: 0xFFF039D9:sub_FFF039D9
loc_FFF0378F:
  ; XREF IN: 0xFFF03761(Code_Near_Jump), 0xFFF0378B(Code_Near_Jump)
  FFF0378F  5B61              movu.b  r6, r1
  FFF03791  3F6601            rtsd    #4, r6-r6
