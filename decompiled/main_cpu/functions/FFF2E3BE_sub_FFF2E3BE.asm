; ============================================================================
; Function: sub_FFF2E3BE
; Address:  0xFFF2E3BE - 0xFFF2E41D (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38C14 (sub_FFF38C14) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2DF2D (sub_FFF2DF2D) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF2E3BE:
  ; XREF IN: 0xFFF38C14(Code_Near_Call)
  FFF2E3BE  396FFB            bsr.w   sub_FFF2DF2D  ; XREF OUT: 0xFFF2DF2D:sub_FFF2DF2D
  FFF2E3C1  FB22D9C00000      mov.l   #byte_C0D9, r2  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF2E3C7  5C25              movu.w  [r2], r5
  FFF2E3C9  75552A            cmp     #2Ah, r5 ; '*'
  FFF2E3CC  2111              bne.b   loc_FFF2E3DD  ; XREF OUT: 0xFFF2E3DD:loc_FFF2E3DD
  FFF2E3CE  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E3D4  5C34              movu.w  [r3], r4
  FFF2E3D6  6214              add     #1, r4
  FFF2E3D8  C72432            mov.b   r4, 32h[r2]
  FFF2E3DB  2E39              bra.b   loc_FFF2E414  ; XREF OUT: 0xFFF2E414:loc_FFF2E414
loc_FFF2E3DD:
  ; XREF IN: 0xFFF2E3CC(Code_Near_Jump)
  FFF2E3DD  75552E            cmp     #2Eh, r5 ; '.'
  FFF2E3E0  2124              bne.b   loc_FFF2E404  ; XREF OUT: 0xFFF2E404:loc_FFF2E404
  FFF2E3E2  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E3E8  5C35              movu.w  [r3], r5
  FFF2E3EA  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E3F0  6215              add     #1, r5
  FFF2E3F2  593440            movu.b  40h[r3], r4
  FFF2E3F5  64F5              and     #0Fh, r5
  FFF2E3F7  7624C300          and     #0C3h, r4
  FFF2E3FB  6C25              shll    #2, r5
  FFF2E3FD  5754              or      r5, r4
  FFF2E3FF  C73440            mov.b   r4, 40h[r3]
  FFF2E402  2E12              bra.b   loc_FFF2E414  ; XREF OUT: 0xFFF2E414:loc_FFF2E414
loc_FFF2E404:
  ; XREF IN: 0xFFF2E3E0(Code_Near_Jump)
  FFF2E404  7555CE            cmp     #-32h, r5
  FFF2E407  210D              bne.b   loc_FFF2E414  ; XREF OUT: 0xFFF2E414:loc_FFF2E414
  FFF2E409  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2E40F  5C35              movu.w  [r3], r5
  FFF2E411  C72534            mov.b   r5, 34h[r2]
loc_FFF2E414:
  ; XREF IN: 0xFFF2E3DB(Code_Near_Jump), 0xFFF2E402(Code_Near_Jump), 0xFFF2E407(Code_Near_Jump)
  FFF2E414  7551D2            cmp     #-2Eh, r1
  FFF2E417  15                beq.s   loc_FFF2E41C  ; XREF OUT: 0xFFF2E41C:loc_FFF2E41C
  FFF2E418  04D5DC00          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF2E41C:
  ; XREF IN: 0xFFF2E417(Code_Near_Jump)
  FFF2E41C  02                rts
