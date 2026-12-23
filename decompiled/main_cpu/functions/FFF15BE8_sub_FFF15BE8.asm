; ============================================================================
; Function: sub_FFF15BE8
; Address:  0xFFF15BE8 - 0xFFF15C3E (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23FFD (sub_FFF23FFD) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF15BD4 (sub_FFF15BD4) [Code_Near_Call]
;   -> 0xFFF15FD6 (sub_FFF15FD6) [Code_Near_Call]
;   -> 0xFFF15F59 (sub_FFF15F59) [Code_Near_Call]
;   -> 0xFFF15D58 (sub_FFF15D58) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF15BE8:
  ; XREF IN: 0xFFF23FFD(Code_Near_Call)
  FFF15BE8  7EA6              push.l  r6
  FFF15BEA  6040              sub     #4, sp
  FFF15BEC  39E8FF            bsr.w   sub_FFF15BD4  ; XREF OUT: 0xFFF15BD4:sub_FFF15BD4
  FFF15BEF  6616              mov.l   #1, r6
  FFF15BF1  6101              cmp     #0, r1
  FFF15BF3  2046              beq.b   loc_FFF15C39  ; XREF OUT: 0xFFF15C39:loc_FFF15C39
  FFF15BF5  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF15BFB  5855              movu.b  [r5], r5
  FFF15BFD  FB421DA80000      mov.l   #byte_A81D, r4  ; XREF OUT: 0x0000A81D:byte_A81D
  FFF15C03  6335              mul     #3, r5
  FFF15C05  4B54              add     r5, r4
  FFF15C07  D040              mov.w   [r4], 4+var_4[sp]
  FFF15C09  FB42E8050000      mov.l   #byte_5E8, r4  ; XREF OUT: 0x000005E8:byte_5E8
  FFF15C0F  5845              movu.b  [r4], r5
  FFF15C11  6011              sub     #1, r1
  FFF15C13  5B12              movu.b  r1, r2
  FFF15C15  6135              cmp     #3, r5
  FFF15C17  12                beq.s   loc_FFF15C21  ; XREF OUT: 0xFFF15C21:loc_FFF15C21
  FFF15C18  6145              cmp     #4, r5
  FFF15C1A  17                beq.s   loc_FFF15C21  ; XREF OUT: 0xFFF15C21:loc_FFF15C21
  FFF15C1B  EF01              mov.l   sp, r1
  FFF15C1D  39B903            bsr.w   sub_FFF15FD6  ; XREF OUT: 0xFFF15FD6:sub_FFF15FD6
  FFF15C20  0E                bra.s   loc_FFF15C26  ; XREF OUT: 0xFFF15C26:loc_FFF15C26
loc_FFF15C21:
  ; XREF IN: 0xFFF15C17(Code_Near_Jump), 0xFFF15C1A(Code_Near_Jump)
  FFF15C21  EF01              mov.l   sp, r1
  FFF15C23  393603            bsr.w   sub_FFF15F59  ; XREF OUT: 0xFFF15F59:sub_FFF15F59
loc_FFF15C26:
  ; XREF IN: 0xFFF15C20(Code_Near_Jump)
  FFF15C26  6601              mov.l   #0, r1
  FFF15C28  393001            bsr.w   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
  FFF15C2B  6606              mov.l   #0, r6
  FFF15C2D  FB42E8050000      mov.l   #byte_5E8, r4  ; XREF OUT: 0x000005E8:byte_5E8
  FFF15C33  C346              mov.b   r6, [r4]
  FFF15C35  05D38103          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF15C39:
  ; XREF IN: 0xFFF15BF3(Code_Near_Jump)
  FFF15C39  EF61              mov.l   r6, r1
  FFF15C3B  3F6602            rtsd    #8, r6-r6
