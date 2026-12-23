; ============================================================================
; Function: sub_FFF7AF85
; Address:  0xFFF7AF85 - 0xFFF7AFB4 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7B343 (sub_FFF7AFB4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7C451 (sub_FFF7C451) [Code_Near_Jump]
; ============================================================================

sub_FFF7AF85:
  ; XREF IN: 0xFFF7B343(Code_Near_Call)
  FFF7AF85  FD7CC1FFFF0F      tst     #0FFFFFh, r1
  FFF7AF8B  211C              bne.b   loc_FFF7AFA7  ; XREF OUT: 0xFFF7AFA7:loc_FFF7AFA7
  FFF7AF8D  6102              cmp     #0, r2
  FFF7AF8F  2118              bne.b   loc_FFF7AFA7  ; XREF OUT: 0xFFF7AFA7:loc_FFF7AFA7
  FFF7AF91  FB22FB21F93F      mov.l   #3FF921FBh, r2
  FFF7AF97  7DF1              btst    #1Fh, r1
  FFF7AF99  17                beq.s   loc_FFF7AFA0  ; XREF OUT: 0xFFF7AFA0:loc_FFF7AFA0
  FFF7AF9A  FB22FB21F9BF      mov.l   #-4006DE05h, r2
loc_FFF7AFA0:
  ; XREF IN: 0xFFF7AF99(Code_Near_Jump)
  FFF7AFA0  FB12182D4454      mov.l   #54442D18h, r1
  FFF7AFA6  02                rts
loc_FFF7AFA7:
  ; XREF IN: 0xFFF7AF8B(Code_Near_Jump), 0xFFF7AF8F(Code_Near_Jump)
  FFF7AFA7  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7AFAD  F84621            mov.l   #21h, [r4] ; '!'
  FFF7AFB0  04A11400          bra.a   sub_FFF7C451  ; XREF OUT: 0xFFF7C451:sub_FFF7C451
