; ============================================================================
; Function: sub_FFF19982
; Address:  0xFFF19982 - 0xFFF199C4 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19962 (sub_FFF19934) [Code_Near_Call]
; ============================================================================

sub_FFF19982:
  ; XREF IN: 0xFFF19962(Code_Near_Call)
  FFF19982  FB5281B90000      mov.l   #byte_B981, r5  ; XREF OUT: 0x0000B981:byte_B981
  FFF19988  F058              bclr    #0, [r5].b
  FFF1998A  FB424BAA0000      mov.l   #byte_AA4B, r4  ; XREF OUT: 0x0000AA4B:byte_AA4B
  FFF19990  F84400            mov.b   #0, [r4]
  FFF19993  F059              bclr    #1, [r5].b
  FFF19995  7FB8              clrpsw  i
loc_FFF19997:
  ; XREF IN: 0xFFF1999C(Code_Near_Jump)
  FFF19997  FD6A05            mvfc    psw, r5
  FFF1999A  7D05              btst    #10h, r5
  FFF1999C  21FB              bne.b   loc_FFF19997  ; XREF OUT: 0xFFF19997:loc_FFF19997
  FFF1999E  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF199A3  FA44141141        mov.b   #41h, 1114h[r4] ; 'A'
  FFF199A8  F1486C            bclr    #0, 6Ch[r4].b
  FFF199AB  F14868            bclr    #0, 68h[r4].b
  FFF199AE  F2400D02          bset    #0, 20Dh[r4].b
  FFF199B2  7FA8              setpsw  i
  FFF199B4  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF199B9  F15060            bset    #0, 60h[r5].b
  FFF199BC  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF199C1  F050              bset    #0, [r5].b
  FFF199C3  02                rts
