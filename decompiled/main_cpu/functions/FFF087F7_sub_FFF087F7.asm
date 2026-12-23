; ============================================================================
; Function: sub_FFF087F7
; Address:  0xFFF087F7 - 0xFFF08865 (size=110 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
; ============================================================================

sub_FFF087F7:
  ; XREF IN: 0xFFF7D9C4(Data_Offset)
  FFF087F7  6611              mov.l   #1, r1
  FFF087F9  0E                bra.s   loc_FFF087FF  ; XREF OUT: 0xFFF087FF:loc_FFF087FF
loc_FFF087FA:
  ; XREF IN: 0xFFF7D9D4(Data_Offset)
  FFF087FA  6621              mov.l   #2, r1
  FFF087FC  0B                bra.s   loc_FFF087FF  ; XREF OUT: 0xFFF087FF:loc_FFF087FF
loc_FFF087FD:
  ; XREF IN: 0xFFF7DA34(Data_Offset)
  FFF087FD  6631              mov.l   #3, r1
loc_FFF087FF:
  ; XREF IN: 0xFFF087F9(Code_Near_Jump), 0xFFF087FC(Code_Near_Jump)
  FFF087FF  6E68              pushm   r6-r8
  FFF08801  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08807  B0DC              movu.b  3[r5], r4
  FFF08809  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0880F  EF18              mov.l   r1, r8
  FFF08811  6626              mov.l   #2, r6
  FFF08813  F457              btst    #7, [r5].b
  FFF08815  214B              bne.b   loc_FFF08860  ; XREF OUT: 0xFFF08860:loc_FFF08860
  FFF08817  EF47              mov.l   r4, r7
  FFF08819  6114              cmp     #1, r4
  FFF0881B  2A45              bgt.b   loc_FFF08860  ; XREF OUT: 0xFFF08860:loc_FFF08860
  FFF0881D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF08823  5A45B105          movu.b  5B1h[r4], r5
  FFF08827  6105              cmp     #0, r5
  FFF08829  2137              bne.b   loc_FFF08860  ; XREF OUT: 0xFFF08860:loc_FFF08860
  FFF0882B  057FAD03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0882F  6101              cmp     #0, r1
  FFF08831  212F              bne.b   loc_FFF08860  ; XREF OUT: 0xFFF08860:loc_FFF08860
  FFF08833  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF08839  B11A              movu.b  5[r1], r2
  FFF0883B  EF83              mov.l   r8, r3
  FFF0883D  FDD925            shll    #19h, r2, r5
  FFF08840  69E5              shlr    #1Eh, r5
  FFF08842  6107              cmp     #0, r7
  FFF08844  1A                bne.s   loc_FFF0884E  ; XREF OUT: 0xFFF0884E:loc_FFF0884E
  FFF08845  5B53              movu.b  r5, r3
  FFF08847  5B85              movu.b  r8, r5
  FFF08849  4753              cmp     r5, r3
  FFF0884B  1B                bne.s   loc_FFF0884E  ; XREF OUT: 0xFFF0884E:loc_FFF0884E
  FFF0884C  6603              mov.l   #0, r3
loc_FFF0884E:
  ; XREF IN: 0xFFF08844(Code_Near_Jump), 0xFFF0884B(Code_Near_Jump)
  FFF0884E  6433              and     #3, r3
  FFF08850  76229F00          and     #9Fh, r2
  FFF08854  6C53              shll    #5, r3
  FFF08856  5732              or      r3, r2
  FFF08858  811A              mov.b   r2, 5[r1]
  FFF0885A  059E6603          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF0885E  6606              mov.l   #0, r6
loc_FFF08860:
  ; XREF IN: 0xFFF08815(Code_Near_Jump), 0xFFF0881B(Code_Near_Jump), 0xFFF08829(Code_Near_Jump), 0xFFF08831(Code_Near_Jump)
  FFF08860  EF61              mov.l   r6, r1
  FFF08862  3F6803            rtsd    #0Ch, r6-r8
