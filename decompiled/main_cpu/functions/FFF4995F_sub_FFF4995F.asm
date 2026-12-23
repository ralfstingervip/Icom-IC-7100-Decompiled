; ============================================================================
; Function: sub_FFF4995F
; Address:  0xFFF4995F - 0xFFF499A6 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF480E9 (sub_FFF480C4) [Code_Near_Call]
; ============================================================================

sub_FFF4995F:
  ; XREF IN: 0xFFF480E9(Code_Near_Call)
  FFF4995F  7EA6              push.l  r6
  FFF49961  6606              mov.l   #0, r6
  FFF49963  5B3F              movu.b  r3, r15
  FFF49965  EF64              mov.l   r6, r4
  FFF49967  6C1F              shll    #1, r15
loc_FFF49969:
  ; XREF IN: 0xFFF4999D(Code_Near_Jump)
  FFF49969  47F4              cmp     r15, r4
  FFF4996B  2836              bge.b   loc_FFF499A1  ; XREF OUT: 0xFFF499A1:loc_FFF499A1
  FFF4996D  FD3813            movu.b  [r1+], r3
  FFF49970  755330            cmp     #30h, r3 ; '0'
  FFF49973  290C              blt.b   loc_FFF4997F  ; XREF OUT: 0xFFF4997F:loc_FFF4997F
  FFF49975  755339            cmp     #39h, r3 ; '9'
  FFF49978  2A07              bgt.b   loc_FFF4997F  ; XREF OUT: 0xFFF4997F:loc_FFF4997F
  FFF4997A  7133D0            add     #-30h, r3, r3
  FFF4997D  2E0F              bra.b   loc_FFF4998C  ; XREF OUT: 0xFFF4998C:loc_FFF4998C
loc_FFF4997F:
  ; XREF IN: 0xFFF49973(Code_Near_Jump), 0xFFF49978(Code_Near_Jump)
  FFF4997F  755341            cmp     #41h, r3 ; 'A'
  FFF49982  291D              blt.b   loc_FFF4999F  ; XREF OUT: 0xFFF4999F:loc_FFF4999F
  FFF49984  755346            cmp     #46h, r3 ; 'F'
  FFF49987  2A18              bgt.b   loc_FFF4999F  ; XREF OUT: 0xFFF4999F:loc_FFF4999F
  FFF49989  7133C9            add     #-37h, r3, r3
loc_FFF4998C:
  ; XREF IN: 0xFFF4997D(Code_Near_Jump)
  FFF4998C  7C04              btst    #0, r4
  FFF4998E  1E                bne.s   loc_FFF49994  ; XREF OUT: 0xFFF49994:loc_FFF49994
  FFF4998F  6C43              shll    #4, r3
  FFF49991  C323              mov.b   r3, [r2]
  FFF49993  08                bra.s   loc_FFF4999B  ; XREF OUT: 0xFFF4999B:loc_FFF4999B
loc_FFF49994:
  ; XREF IN: 0xFFF4998E(Code_Near_Jump)
  FFF49994  5825              movu.b  [r2], r5
  FFF49996  5735              or      r3, r5
  FFF49998  FD2025            mov.b   r5, [r2+]
loc_FFF4999B:
  ; XREF IN: 0xFFF49993(Code_Near_Jump)
  FFF4999B  6214              add     #1, r4
  FFF4999D  2ECC              bra.b   loc_FFF49969  ; XREF OUT: 0xFFF49969:loc_FFF49969
loc_FFF4999F:
  ; XREF IN: 0xFFF49982(Code_Near_Jump), 0xFFF49987(Code_Near_Jump)
  FFF4999F  6616              mov.l   #1, r6
loc_FFF499A1:
  ; XREF IN: 0xFFF4996B(Code_Near_Jump)
  FFF499A1  EF61              mov.l   r6, r1
  FFF499A3  3F6601            rtsd    #4, r6-r6
