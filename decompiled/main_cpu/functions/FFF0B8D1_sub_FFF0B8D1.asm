; ============================================================================
; Function: sub_FFF0B8D1
; Address:  0xFFF0B8D1 - 0xFFF0B911 (size=64 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0AC92 (sub_FFF0AC7A) [Code_Near_Call]
;   <- 0xFFF0B939 (sub_FFF0B911) [Code_Near_Call]
; ============================================================================

sub_FFF0B8D1:
  ; XREF IN: 0xFFF0AC92(Code_Near_Call), 0xFFF0B939(Code_Near_Call)
  FFF0B8D1  7EA6              push.l  r6
  FFF0B8D3  FB52E7E90000      mov.l   #byte_E9E7, r5  ; XREF OUT: 0x0000E9E7:byte_E9E7
  FFF0B8D9  EF16              mov.l   r1, r6
  FFF0B8DB  F456              btst    #6, [r5].b
  FFF0B8DD  11                beq.s   loc_FFF0B8E6  ; XREF OUT: 0xFFF0B8E6:loc_FFF0B8E6
  FFF0B8DE  7545FF            mov.l   #-1, r5
  FFF0B8E1  FD2065            mov.b   r5, [r6+]
  FFF0B8E4  2E20              bra.b   loc_FFF0B904  ; XREF OUT: 0xFFF0B904:loc_FFF0B904
loc_FFF0B8E6:
  ; XREF IN: 0xFFF0B8DD(Code_Near_Jump)
  FFF0B8E6  FB2256EA0000      mov.l   #byte_EA56, r2  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF0B8EC  754314            mov.l   #14h, r3
  FFF0B8EF  EF61              mov.l   r6, r1
  FFF0B8F1  7F8F              smovf
  FFF0B8F3  716614            add     #14h, r6, r6
  FFF0B8F6  FB22E8E90000      mov.l   #byte_E9E8, r2  ; XREF OUT: 0x0000E9E8:byte_E9E8
  FFF0B8FC  66C3              mov.l   #0Ch, r3
  FFF0B8FE  EF61              mov.l   r6, r1
  FFF0B900  7F8F              smovf
  FFF0B902  62C6              add     #0Ch, r6
loc_FFF0B904:
  ; XREF IN: 0xFFF0B8E4(Code_Near_Jump)
  FFF0B904  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0B90A  F05E              bclr    #6, [r5].b
  FFF0B90C  EF61              mov.l   r6, r1
  FFF0B90E  3F6601            rtsd    #4, r6-r6
