; ============================================================================
; Function: sub_FFF0C20F
; Address:  0xFFF0C20F - 0xFFF0C249 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26A34 (sub_FFF26956) [Code_Near_Call]
; ============================================================================

sub_FFF0C20F:
  ; XREF IN: 0xFFF26A34(Code_Near_Call)
  FFF0C20F  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C215  6604              mov.l   #0, r4
  FFF0C217  A8D5              mov.l   8[r5], r5
  FFF0C219  FF0244            sub     r4, r4, r2
  FFF0C21C  4325              sub     r2, r5
  FFF0C21E  751564            mul     #64h, r5 ; 'd'
  FFF0C221  FBFE20DF01        mov.l   #byte_1DF20, r15  ; XREF OUT: 0x0001DF20:byte_1DF20
  FFF0C226  7251800C          add     #0C80h, r5, r1
  FFF0C22A  FF254F            add     r4, r15, r5
  FFF0C22D  4B4F              add     r4, r15
  FFF0C22F  434F              sub     r4, r15
  FFF0C231  432F              sub     r2, r15
  FFF0C233  FF0345            sub     r4, r5, r3
  FFF0C236  71F51F            add     #1Fh, r15, r5
  FFF0C239  4323              sub     r2, r3
  FFF0C23B  75251F            and     #1Fh, r5
  FFF0C23E  4353              sub     r5, r3
  FFF0C240  71333F            add     #3Fh, r3, r3 ; '?'
  FFF0C243  FC2731            divu    r3, r1
  FFF0C246  5B11              movu.b  r1, r1
  FFF0C248  02                rts
