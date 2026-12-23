; ============================================================================
; Function: sub_FFF42760
; Address:  0xFFF42760 - 0xFFF4278F (size=47 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF42956 (sub_FFF42956) [Code_Near_Call]
; ============================================================================

sub_FFF42760:
  ; XREF IN: 0xFFF875F8(Data_Offset)
  FFF42760  FB4292DA0000      mov.l   #byte_DA92, r4  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42766  EF12              mov.l   r1, r2
  FFF42768  F446              btst    #6, [r4].b
  FFF4276A  16                beq.s   loc_FFF42770  ; XREF OUT: 0xFFF42770:loc_FFF42770
  FFF4276B  7542F2            mov.l   #-0Eh, r2
  FFF4276E  2E1E              bra.b   loc_FFF4278C  ; XREF OUT: 0xFFF4278C:loc_FFF4278C
loc_FFF42770:
  ; XREF IN: 0xFFF4276A(Code_Near_Jump)
  FFF42770  F440              btst    #0, [r4].b
  FFF42772  1E                bne.s   loc_FFF42778  ; XREF OUT: 0xFFF42778:loc_FFF42778
  FFF42773  7542F1            mov.l   #-0Fh, r2
  FFF42776  2E16              bra.b   loc_FFF4278C  ; XREF OUT: 0xFFF4278C:loc_FFF4278C
loc_FFF42778:
  ; XREF IN: 0xFFF42772(Code_Near_Jump)
  FFF42778  F443              btst    #3, [r4].b
  FFF4277A  FCDB52            scgeu.l r5
  FFF4277D  EF53              mov.l   r5, r3
  FFF4277F  F441              btst    #1, [r4].b
  FFF42781  FCDB52            scgeu.l r5
  FFF42784  5753              or      r5, r3
  FFF42786  1E                bne.s   loc_FFF4278C  ; XREF OUT: 0xFFF4278C:loc_FFF4278C
  FFF42787  39CF01            bsr.w   sub_FFF42956  ; XREF OUT: 0xFFF42956:sub_FFF42956
  FFF4278A  6612              mov.l   #1, r2
loc_FFF4278C:
  ; XREF IN: 0xFFF4276E(Code_Near_Jump), 0xFFF42776(Code_Near_Jump), 0xFFF42786(Code_Near_Jump)
  FFF4278C  5B21              movu.b  r2, r1
  FFF4278E  02                rts
