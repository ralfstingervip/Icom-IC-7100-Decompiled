; ============================================================================
; Function: sub_2A9B6
; Address:  0x0002A9B6 - 0x0002A9F6 (size=64 bytes, chunks=1)
; Callers (2):
;   <- 0x00024D6A (sub_24D41) [Code_Near_Call]
;   <- 0x00028CAC (sub_28C83) [Code_Near_Call]
; Callees (2):
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x0002A983 (sub_2A983) [Code_Near_Call]
; ============================================================================

sub_2A9B6:
  ; XREF IN: 0x00024D6A(Code_Near_Call), 0x00028CAC(Code_Near_Call)
  0002A9B6  4EFF              aadd    #-1, SP
  0002A9B8  08FF7C            call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  0002A9BB  04042B            bcc     loc_2A9E9, T0 == #0  ; XREF OUT: 0x0002A9E9:loc_2A9E9
  0002A9BE  3C1A              mov     #1, AR2
  0002A9C0  7C000194          sub     #1, T0, AR1
  0002A9C4  12A894            cmpu    AR2 >= AR1, TC1
  0002A9C7  3C04              mov     #0, T0
  0002A9C9  9EF4              xccpart !TC1
  0002A9CB  E60100            mov     #0, *AR0
  0002A9CE  9EF4              xccpart !TC1
  0002A9D0  04741F            bcc     loc_2A9F2, !TC1  ; XREF OUT: 0x0002A9F2:loc_2A9F2
  0002A9D3  2254              mov     T1, T0
  0002A9D5  08FFAB            call    sub_2A983  ; XREF OUT: 0x0002A983:sub_2A983
  0002A9D8  7A08001A          mov     #800h << #16, AC1
  0002A9DC  5340              || mov T0, hi(AC0)
  0002A9DE  2610              sub     AC1, AC0
  0002A9E0  100730            sftl    AC0, #-16
  0002A9E3  C401              mov     T0, *AR0
  0002A9E5  2304              || mov AC0, T0
  0002A9E7  4A05              b       loc_2A9EE  ; XREF OUT: 0x0002A9EE:loc_2A9EE
loc_2A9E9:
  ; XREF IN: 0x0002A9BB(Code_Near_Jump)
  0002A9E9  2254              mov     T1, T0
  0002A9EB  08FF95            call    sub_2A983  ; XREF OUT: 0x0002A983:sub_2A983
loc_2A9EE:
  ; XREF IN: 0x0002A9E7(Code_Near_Jump)
  0002A9EE  C401              mov     T0, *AR0
  0002A9F0  3D14              || mov #1, T0
loc_2A9F2:
  ; XREF IN: 0x0002A9D0(Code_Near_Jump)
  0002A9F2  4E01              aadd    #1, SP
  0002A9F4  4804              ret
