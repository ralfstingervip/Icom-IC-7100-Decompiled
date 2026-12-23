; ============================================================================
; Function: sub_FFF3E237
; Address:  0xFFF3E237 - 0xFFF3E27F (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3E1BB (sub_FFF3E140) [Code_Near_Call]
; ============================================================================

sub_FFF3E237:
  ; XREF IN: 0xFFF3E1BB(Code_Near_Call)
  FFF3E237  7EA6              push.l  r6
  FFF3E239  FBF286D90000      mov.l   #byte_D986, r15  ; XREF OUT: 0x0000D986:byte_D986
  FFF3E23F  58F4              movu.b  [r15], r4
  FFF3E241  6214              add     #1, r4
  FFF3E243  5B44              movu.b  r4, r4
  FFF3E245  75543C            cmp     #3Ch, r4 ; '<'
  FFF3E248  2834              bge.b   loc_FFF3E27C  ; XREF OUT: 0xFFF3E27C:loc_FFF3E27C
  FFF3E24A  FB3284D90000      mov.l   #byte_D984, r3  ; XREF OUT: 0x0000D984:byte_D984
  FFF3E250  59323E            movu.b  3Eh[r3], r2
  FFF3E253  6022              sub     #2, r2
  FFF3E255  5B23              movu.b  r2, r3
  FFF3E257  FF2543            add     r4, r3, r5
  FFF3E25A  6015              sub     #1, r5
  FFF3E25C  75553C            cmp     #3Ch, r5 ; '<'
  FFF3E25F  281D              bge.b   loc_FFF3E27C  ; XREF OUT: 0xFFF3E27C:loc_FFF3E27C
  FFF3E261  FB1240D90000      mov.l   #byte_D940, r1  ; XREF OUT: 0x0000D940:byte_D940
  FFF3E267  EF46              mov.l   r4, r6
  FFF3E269  4B41              add     r4, r1
  FFF3E26B  71F201            add     #1, r15, r2
  FFF3E26E  7F8F              smovf
  FFF3E270  6116              cmp     #1, r6
  FFF3E272  1A                bne.s   loc_FFF3E27C  ; XREF OUT: 0xFFF3E27C:loc_FFF3E27C
  FFF3E273  FB42C3D90000      mov.l   #byte_D9C3, r4  ; XREF OUT: 0x0000D9C3:byte_D9C3
  FFF3E279  F84401            mov.b   #1, [r4]
loc_FFF3E27C:
  ; XREF IN: 0xFFF3E248(Code_Near_Jump), 0xFFF3E25F(Code_Near_Jump), 0xFFF3E272(Code_Near_Jump)
  FFF3E27C  3F6601            rtsd    #4, r6-r6
