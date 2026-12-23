; ============================================================================
; Function: sub_FFF406EF
; Address:  0xFFF406EF - 0xFFF4070B (size=28 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4071B (sub_FFF4070B) [Code_Near_Call]
;   <- 0xFFF40745 (sub_FFF4072C) [Code_Near_Call]
;   <- 0xFFF40766 (sub_FFF4075B) [Code_Near_Jump]
;   <- 0xFFF40773 (sub_FFF40769) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF031A2 (sub_FFF031A2) [Code_Near_Call]
; ============================================================================

sub_FFF406EF:
  ; XREF IN: 0xFFF4071B(Code_Near_Call), 0xFFF40745(Code_Near_Call), 0xFFF40766(Code_Near_Jump), 0xFFF40773(Code_Near_Call)
  FFF406EF  7FB8              clrpsw  i
loc_FFF406F1:
  ; XREF IN: 0xFFF406F6(Code_Near_Jump)
  FFF406F1  FD6A05            mvfc    psw, r5
  FFF406F4  7D05              btst    #10h, r5
  FFF406F6  21FB              bne.b   loc_FFF406F1  ; XREF OUT: 0xFFF406F1:loc_FFF406F1
  FFF406F8  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF406FD  F24F0F02          bclr    #7, 20Fh[r4].b
  FFF40701  F1487F            bclr    #0, 7Fh[r4].b
  FFF40704  059E2AFC          bsr.a   sub_FFF031A2  ; XREF OUT: 0xFFF031A2:sub_FFF031A2
  FFF40708  7FA8              setpsw  i
  FFF4070A  02                rts
