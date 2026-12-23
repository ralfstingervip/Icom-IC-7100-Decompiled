; ============================================================================
; Function: sub_FFF21EFA
; Address:  0xFFF21EFA - 0xFFF21F1D (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF21EDC (sub_FFF21EF0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF2AC55 (sub_FFF2AC55) [Code_Near_Call]
; ============================================================================

sub_FFF21EFA:
  ; XREF IN: 0xFFF21EDC(Code_Near_Call), 0xFFF21EB5(Data_Offset), 0xFFF21ECC(Data_Offset)
  FFF21EFA  05AE4901          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF21EFE  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21F04  F5554A            btst    #5, 4Ah[r5].b
  FFF21F07  FCDB22            scgeu.l r2
  FFF21F0A  F5564A            btst    #6, 4Ah[r5].b
  FFF21F0D  FCDB52            scgeu.l r5
  FFF21F10  FD74D501          xor     #1, r5
  FFF21F14  EF51              mov.l   r5, r1
  FFF21F16  053F8D00          bsr.a   sub_FFF2AC55  ; XREF OUT: 0xFFF2AC55:sub_FFF2AC55
  FFF21F1A  6601              mov.l   #0, r1
  FFF21F1C  02                rts
