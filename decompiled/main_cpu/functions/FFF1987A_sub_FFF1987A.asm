; ============================================================================
; Function: sub_FFF1987A
; Address:  0xFFF1987A - 0xFFF198C6 (size=76 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CE2A (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D9D (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F1A (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2907F (sub_FFF28FBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF356B7 (sub_FFF356B7) [Code_Near_Call]
; ============================================================================

sub_FFF1987A:
  ; XREF IN: 0xFFF1CE2A(Code_Near_Call), 0xFFF28D9D(Code_Near_Call), 0xFFF28F1A(Code_Near_Call), 0xFFF2907F(Code_Near_Call)
  FFF1987A  7EA6              push.l  r6
  FFF1987C  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF19882  6606              mov.l   #0, r6
  FFF19884  F456              btst    #6, [r5].b
  FFF19886  2032              beq.b   loc_FFF198B8  ; XREF OUT: 0xFFF198B8:loc_FFF198B8
  FFF19888  FB42A9D50000      mov.l   #byte_D5A9, r4  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF1988E  F440              btst    #0, [r4].b
  FFF19890  FCDB52            scgeu.l r5
  FFF19893  715200            add     #0, r5, r2
  FFF19896  2013              beq.b   loc_FFF198A9  ; XREF OUT: 0xFFF198A9:loc_FFF198A9
  FFF19898  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF1989E  5835              movu.b  [r3], r5
  FFF198A0  755564            cmp     #64h, r5 ; 'd'
  FFF198A3  2906              blt.b   loc_FFF198A9  ; XREF OUT: 0xFFF198A9:loc_FFF198A9
  FFF198A5  F048              bclr    #0, [r4].b
  FFF198A7  6602              mov.l   #0, r2
loc_FFF198A9:
  ; XREF IN: 0xFFF19896(Code_Near_Jump), 0xFFF198A3(Code_Near_Jump)
  FFF198A9  6102              cmp     #0, r2
  FFF198AB  210D              bne.b   loc_FFF198B8  ; XREF OUT: 0xFFF198B8:loc_FFF198B8
  FFF198AD  050ABE01          bsr.a   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF198B1  7551D9            cmp     #-27h, r1
  FFF198B4  2904              blt.b   loc_FFF198B8  ; XREF OUT: 0xFFF198B8:loc_FFF198B8
  FFF198B6  6616              mov.l   #1, r6
loc_FFF198B8:
  ; XREF IN: 0xFFF19886(Code_Near_Jump), 0xFFF198AB(Code_Near_Jump), 0xFFF198B4(Code_Near_Jump)
  FFF198B8  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF198BE  7C06              btst    #0, r6
  FFF198C0  FCE452            bmgeu   #1, [r5].b
  FFF198C3  3F6601            rtsd    #4, r6-r6
