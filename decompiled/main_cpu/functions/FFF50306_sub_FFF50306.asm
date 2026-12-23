; ============================================================================
; Function: sub_FFF50306
; Address:  0xFFF50306 - 0xFFF50320 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF502BA (sub_FFF50296) [Code_Near_Jump]
;   <- 0xFFF50329 (sub_FFF50320) [Code_Near_Call]
; ============================================================================

sub_FFF50306:
  ; XREF IN: 0xFFF502BA(Code_Near_Jump), 0xFFF50329(Code_Near_Call)
  FFF50306  7FB8              clrpsw  i
loc_FFF50308:
  ; XREF IN: 0xFFF5030D(Code_Near_Jump)
  FFF50308  FD6A05            mvfc    psw, r5
  FFF5030B  7D05              btst    #10h, r5
  FFF5030D  21FB              bne.b   loc_FFF50308  ; XREF OUT: 0xFFF50308:loc_FFF50308
  FFF5030F  6605              mov.l   #0, r5
  FFF50311  FB42DC0E0000      mov.l   #byte_EDC, r4  ; XREF OUT: 0x00000EDC:byte_EDC
  FFF50317  A04D              mov.l   r5, 4[r4]
  FFF50319  A0C5              mov.l   r5, 8[r4]
  FFF5031B  8345              mov.b   r5, 0Ch[r4]
  FFF5031D  7FA8              setpsw  i
  FFF5031F  02                rts
