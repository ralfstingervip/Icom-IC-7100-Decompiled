; ============================================================================
; Function: sub_FFF2E667
; Address:  0xFFF2E667 - 0xFFF2E6B7 (size=80 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2E727 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F51C (sub_FFF2F4CF) [Code_Near_Call]
;   <- 0xFFF2F58B (sub_FFF2F4CF) [Code_Near_Call]
;   <- 0xFFF31D59 (sub_FFF31CBC) [Code_Near_Call]
;   <- 0xFFF31E0F (sub_FFF31D7E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
; ============================================================================

sub_FFF2E667:
  ; XREF IN: 0xFFF2E727(Code_Near_Call), 0xFFF2F51C(Code_Near_Call), 0xFFF2F58B(Code_Near_Call), 0xFFF31D59(Code_Near_Call), 0xFFF31E0F(Code_Near_Call)
  FFF2E667  6E67              pushm   r6-r7
  FFF2E669  FBF222340000      mov.l   #byte_3422, r15  ; XREF OUT: 0x00003422:byte_3422
  FFF2E66F  5CF5              movu.w  [r15], r5
  FFF2E671  EF26              mov.l   r2, r6
  FFF2E673  6A25              shar    #2, r5
  FFF2E675  6215              add     #1, r5
  FFF2E677  5F52              movu.w  r5, r2
  FFF2E679  EF37              mov.l   r3, r7
  FFF2E67B  393C00            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF2E67E  FB4224340000      mov.l   #byte_3424, r4  ; XREF OUT: 0x00003424:byte_3424
  FFF2E684  5C45              movu.w  [r4], r5
  FFF2E686  EF61              mov.l   r6, r1
  FFF2E688  6A25              shar    #2, r5
  FFF2E68A  6215              add     #1, r5
  FFF2E68C  5F52              movu.w  r5, r2
  FFF2E68E  392900            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF2E691  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF2E697  5C54              movu.w  [r5], r4
  FFF2E699  FBF222340000      mov.l   #byte_3422, r15  ; XREF OUT: 0x00003422:byte_3422
  FFF2E69F  06C0F4            sub     [r15].uw, r4
  FFF2E6A2  DF44              mov.w   r4, r4
  FFF2E6A4  6104              cmp     #0, r4
  FFF2E6A6  290A              blt.b   loc_FFF2E6B0  ; XREF OUT: 0xFFF2E6B0:loc_FFF2E6B0
  FFF2E6A8  6144              cmp     #4, r4
  FFF2E6AA  2806              bge.b   loc_FFF2E6B0  ; XREF OUT: 0xFFF2E6B0:loc_FFF2E6B0
  FFF2E6AC  714501            add     #1, r4, r5
  FFF2E6AF  0B                bra.s   loc_FFF2E6B2  ; XREF OUT: 0xFFF2E6B2:loc_FFF2E6B2
loc_FFF2E6B0:
  ; XREF IN: 0xFFF2E6A6(Code_Near_Jump), 0xFFF2E6AA(Code_Near_Jump)
  FFF2E6B0  6605              mov.l   #0, r5
loc_FFF2E6B2:
  ; XREF IN: 0xFFF2E6AF(Code_Near_Jump)
  FFF2E6B2  C375              mov.b   r5, [r7]
  FFF2E6B4  3F6702            rtsd    #8, r6-r7
