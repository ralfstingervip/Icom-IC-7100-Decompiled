; ============================================================================
; Function: sub_FFF0213E
; Address:  0xFFF0213E - 0xFFF021B9 (size=123 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF17549 (sub_FFF1753A) [Code_Near_Jump]
;   <- 0xFFF17596 (sub_FFF1754D) [Code_Near_Call]
;   <- 0xFFF1759C (sub_FFF1754D) [Code_Near_Call]
;   <- 0xFFF17605 (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF0213E:
  ; XREF IN: 0xFFF17549(Code_Near_Jump), 0xFFF17596(Code_Near_Call), 0xFFF1759C(Code_Near_Call), 0xFFF17605(Code_Near_Call)
  FFF0213E  6E25              pushm   r2-r5
  FFF02140  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF02145  5845              movu.b  [r4], r5
  FFF02147  FB2E10C008        mov.l   #byte_8C010, r2  ; XREF OUT: 0x0008C010:byte_8C010
  FFF0214C  5823              movu.b  [r2], r3
  FFF0214E  7A75              bclr    #7, r5
  FFF02150  C345              mov.b   r5, [r4]
  FFF02152  7873              bset    #7, r3
  FFF02154  C323              mov.b   r3, [r2]
  FFF02156  03                nop
  FFF02157  03                nop
  FFF02158  03                nop
  FFF02159  03                nop
  FFF0215A  03                nop
  FFF0215B  03                nop
  FFF0215C  03                nop
  FFF0215D  03                nop
  FFF0215E  03                nop
  FFF0215F  03                nop
  FFF02160  03                nop
  FFF02161  03                nop
  FFF02162  03                nop
  FFF02163  03                nop
  FFF02164  03                nop
  FFF02165  03                nop
  FFF02166  03                nop
  FFF02167  03                nop
  FFF02168  03                nop
  FFF02169  03                nop
  FFF0216A  03                nop
  FFF0216B  03                nop
  FFF0216C  03                nop
  FFF0216D  03                nop
  FFF0216E  03                nop
  FFF0216F  03                nop
  FFF02170  03                nop
  FFF02171  03                nop
  FFF02172  03                nop
  FFF02173  03                nop
  FFF02174  03                nop
  FFF02175  03                nop
  FFF02176  03                nop
  FFF02177  03                nop
  FFF02178  03                nop
  FFF02179  03                nop
  FFF0217A  03                nop
  FFF0217B  03                nop
  FFF0217C  03                nop
  FFF0217D  03                nop
  FFF0217E  03                nop
  FFF0217F  03                nop
  FFF02180  03                nop
  FFF02181  03                nop
  FFF02182  03                nop
  FFF02183  03                nop
  FFF02184  03                nop
  FFF02185  03                nop
  FFF02186  03                nop
  FFF02187  03                nop
  FFF02188  03                nop
  FFF02189  03                nop
  FFF0218A  03                nop
  FFF0218B  03                nop
  FFF0218C  03                nop
  FFF0218D  7865              bset    #6, r5
  FFF0218F  C345              mov.b   r5, [r4]
  FFF02191  03                nop
  FFF02192  03                nop
  FFF02193  03                nop
  FFF02194  03                nop
  FFF02195  03                nop
  FFF02196  03                nop
  FFF02197  03                nop
  FFF02198  03                nop
  FFF02199  03                nop
  FFF0219A  03                nop
  FFF0219B  03                nop
  FFF0219C  03                nop
  FFF0219D  03                nop
  FFF0219E  03                nop
  FFF0219F  03                nop
  FFF021A0  03                nop
  FFF021A1  03                nop
  FFF021A2  03                nop
  FFF021A3  03                nop
  FFF021A4  03                nop
  FFF021A5  03                nop
  FFF021A6  03                nop
  FFF021A7  03                nop
  FFF021A8  03                nop
  FFF021A9  03                nop
  FFF021AA  03                nop
  FFF021AB  03                nop
  FFF021AC  03                nop
  FFF021AD  03                nop
  FFF021AE  03                nop
  FFF021AF  03                nop
  FFF021B0  03                nop
  FFF021B1  03                nop
  FFF021B2  7A73              bclr    #7, r3
  FFF021B4  C323              mov.b   r3, [r2]
  FFF021B6  6F25              popm    r2-r5
  FFF021B8  02                rts
