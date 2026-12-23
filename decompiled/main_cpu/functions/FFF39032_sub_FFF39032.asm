; ============================================================================
; Function: sub_FFF39032
; Address:  0xFFF39032 - 0xFFF39056 (size=36 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF39032:
  ; XREF IN: 0xFFF3905A(Data_Offset)
  FFF39032  05B3C902          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF39036  6101              cmp     #0, r1
  FFF39038  2113              bne.b   loc_FFF3904B  ; XREF OUT: 0xFFF3904B:loc_FFF3904B
  FFF3903A  6604              mov.l   #0, r4
  FFF3903C  FB22278FF3FF      mov.l   #sub_FFF38F27, r2  ; XREF OUT: 0xFFF38F27:sub_FFF38F27
  FFF39042  754119            mov.l   #19h, r1
  FFF39045  EF43              mov.l   r4, r3
  FFF39047  04267FFD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF3904B:
  ; XREF IN: 0xFFF39038(Code_Near_Jump)
  FFF3904B  6612              mov.l   #1, r2
  FFF3904D  75413E            mov.l   #3Eh, r1 ; '>'
  FFF39050  6603              mov.l   #0, r3
  FFF39052  045C7FFD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
