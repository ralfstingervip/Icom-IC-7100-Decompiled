; ============================================================================
; Function: sub_FFF78099
; Address:  0xFFF78099 - 0xFFF780B2 (size=25 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF78134 (sub_FFF78105) [Code_Near_Call]
;   <- 0xFFF7860F (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78626 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF7876F (sub_FFF78653) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Jump]
; ============================================================================

sub_FFF78099:
  ; XREF IN: 0xFFF78134(Code_Near_Call), 0xFFF7860F(Code_Near_Call), 0xFFF78626(Code_Near_Call), 0xFFF7876F(Code_Near_Call)
  FFF78099  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7809F  EC51              mov.l   [r5], r1
  FFF780A1  A81D              mov.l   4[r1], r5
  FFF780A3  7A05              bclr    #0, r5
  FFF780A5  A01D              mov.l   r5, 4[r1]
  FFF780A7  7CA5              btst    #0Ah, r5
  FFF780A9  10                beq.s   loc_FFF780B1  ; XREF OUT: 0xFFF780B1:loc_FFF780B1
  FFF780AA  7AA5              bclr    #0Ah, r5
  FFF780AC  A01D              mov.l   r5, 4[r1]
  FFF780AE  3867EE            bra.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF780B1:
  ; XREF IN: 0xFFF780A9(Code_Near_Jump)
  FFF780B1  02                rts
