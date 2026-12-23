; ============================================================================
; Function: sub_FFF04E33
; Address:  0xFFF04E33 - 0xFFF04EE7 (size=180 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42625 (sub_FFF42614) [Code_Near_Jump]
; ============================================================================

sub_FFF04E33:
  ; XREF IN: 0xFFF42625(Code_Near_Jump)
  FFF04E33  FB4247890000      mov.l   #byte_8947, r4  ; XREF OUT: 0x00008947:byte_8947
  FFF04E39  F84400            mov.b   #0, [r4]
  FFF04E3C  FB5242890000      mov.l   #byte_8942, r5  ; XREF OUT: 0x00008942:byte_8942
  FFF04E42  7544AB            mov.l   #-55h, r4
  FFF04E45  F8520010F000      mov.l   #byte_F01000, [r5]  ; XREF OUT: 0x00F01000:byte_F01000
  FFF04E4B  8154              mov.b   r4, 4[r5]
  FFF04E4D  FB523D890000      mov.l   #byte_893D, r5  ; XREF OUT: 0x0000893D:byte_893D
  FFF04E53  8154              mov.b   r4, 4[r5]
  FFF04E55  6605              mov.l   #0, r5
  FFF04E57  FB3211890000      mov.l   #byte_8911, r3  ; XREF OUT: 0x00008911:byte_8911
  FFF04E5D  C335              mov.b   r5, [r3]
  FFF04E5F  FB3295DA0000      mov.l   #byte_DA95, r3  ; XREF OUT: 0x0000DA95:byte_DA95
  FFF04E65  C335              mov.b   r5, [r3]
  FFF04E67  FB3248890000      mov.l   #byte_8948, r3  ; XREF OUT: 0x00008948:byte_8948
  FFF04E6D  C335              mov.b   r5, [r3]
  FFF04E6F  FB3214890000      mov.l   #byte_8914, r3  ; XREF OUT: 0x00008914:byte_8914
  FFF04E75  C335              mov.b   r5, [r3]
  FFF04E77  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF04E7D  F059              bclr    #1, [r5].b
  FFF04E7F  F05E              bclr    #6, [r5].b
  FFF04E81  F05D              bclr    #5, [r5].b
  FFF04E83  F05C              bclr    #4, [r5].b
  FFF04E85  F053              bset    #3, [r5].b
  FFF04E87  F058              bclr    #0, [r5].b
  FFF04E89  F05A              bclr    #2, [r5].b
  FFF04E8B  FB524A890000      mov.l   #byte_894A, r5  ; XREF OUT: 0x0000894A:byte_894A
  FFF04E91  F854C0            mov.b   #-40h, [r5]
  FFF04E94  815C              mov.b   r4, 5[r5]
  FFF04E96  6602              mov.l   #0, r2
  FFF04E98  FB4250890000      mov.l   #byte_8950, r4  ; XREF OUT: 0x00008950:byte_8950
  FFF04E9E  C342              mov.b   r2, [r4]
  FFF04EA0  FB4251890000      mov.l   #byte_8951, r4  ; XREF OUT: 0x00008951:byte_8951
  FFF04EA6  C342              mov.b   r2, [r4]
  FFF04EA8  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF04EAE  E342              mov.l   r2, [r4]
  FFF04EB0  FB423B890000      mov.l   #byte_893B, r4  ; XREF OUT: 0x0000893B:byte_893B
  FFF04EB6  C342              mov.b   r2, [r4]
  FFF04EB8  FB4215890000      mov.l   #byte_8915, r4  ; XREF OUT: 0x00008915:byte_8915
  FFF04EBE  FB3249890000      mov.l   #byte_8949, r3  ; XREF OUT: 0x00008949:byte_8949
  FFF04EC4  C342              mov.b   r2, [r4]
  FFF04EC6  FB4216890000      mov.l   #byte_8916, r4  ; XREF OUT: 0x00008916:byte_8916
  FFF04ECC  F83400            mov.b   #0, [r3]
  FFF04ECF  C342              mov.b   r2, [r4]
  FFF04ED1  FB1217890000      mov.l   #byte_8917, r1  ; XREF OUT: 0x00008917:byte_8917
  FFF04ED7  754310            mov.l   #10h, r3
  FFF04EDA  7F88              sstr.b
  FFF04EDC  FB5294DA0000      mov.l   #byte_DA94, r5  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF04EE2  F456              btst    #6, [r5].b
  FFF04EE4  2002              beq.b   loc_FFF04EE6  ; XREF OUT: 0xFFF04EE6:loc_FFF04EE6
loc_FFF04EE6:
  ; XREF IN: 0xFFF04EE4(Code_Near_Jump)
  FFF04EE6  02                rts
