; ============================================================================
; Function: sub_FFF2048A
; Address:  0xFFF2048A - 0xFFF204C8 (size=62 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2CE24 (sub_FFF2CE24) [Code_Near_Call]
; ============================================================================

sub_FFF2048A:
  ; XREF IN: 0xFFF7F8A4(Data_Offset)
  FFF2048A  6601              mov.l   #0, r1
  FFF2048C  0B                bra.s   loc_FFF2048F  ; XREF OUT: 0xFFF2048F:loc_FFF2048F
loc_FFF2048D:
  ; XREF IN: 0xFFF7F8AC(Data_Offset)
  FFF2048D  6611              mov.l   #1, r1
loc_FFF2048F:
  ; XREF IN: 0xFFF2048C(Code_Near_Jump)
  FFF2048F  7EA6              push.l  r6
  FFF20491  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20497  B94D              movu.w  0Ah[r4], r5
  FFF20499  6626              mov.l   #2, r6
  FFF2049B  755578            cmp     #78h, r5 ; 'x'
  FFF2049E  2018              beq.b   loc_FFF204B6  ; XREF OUT: 0xFFF204B6:loc_FFF204B6
  FFF204A0  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF204A6  F456              btst    #6, [r5].b
  FFF204A8  FCDB22            scgeu.l r2
  FFF204AB  5B11              movu.b  r1, r1
  FFF204AD  0577C900          bsr.a   sub_FFF2CE24  ; XREF OUT: 0xFFF2CE24:sub_FFF2CE24
  FFF204B1  6101              cmp     #0, r1
  FFF204B3  13                beq.s   loc_FFF204B6  ; XREF OUT: 0xFFF204B6:loc_FFF204B6
  FFF204B4  6616              mov.l   #1, r6
loc_FFF204B6:
  ; XREF IN: 0xFFF2049E(Code_Near_Jump), 0xFFF204B3(Code_Near_Jump)
  FFF204B6  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF204BC  EF61              mov.l   r6, r1
  FFF204BE  F456              btst    #6, [r5].b
  FFF204C0  13                beq.s   loc_FFF204C3  ; XREF OUT: 0xFFF204C3:loc_FFF204C3
  FFF204C1  6601              mov.l   #0, r1
loc_FFF204C3:
  ; XREF IN: 0xFFF204C0(Code_Near_Jump)
  FFF204C3  5B11              movu.b  r1, r1
  FFF204C5  3F6601            rtsd    #4, r6-r6
