; ============================================================================
; Function: sub_FFF461A7
; Address:  0xFFF461A7 - 0xFFF46211 (size=106 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF4638E (sub_FFF46310) [Code_Near_Jump]
;   <- 0xFFF474CA (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47597 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4764E (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47707 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF477C2 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47855 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF478E6 (sub_FFF470BC) [Code_Near_Call]
; ============================================================================

sub_FFF461A7:
  ; XREF IN: 0xFFF4638E(Code_Near_Jump), 0xFFF474CA(Code_Near_Call), 0xFFF47597(Code_Near_Call), 0xFFF4764E(Code_Near_Call), 0xFFF47707(Code_Near_Call), 0xFFF477C2(Code_Near_Call), 0xFFF47855(Code_Near_Call), 0xFFF478E6(Code_Near_Call)
  FFF461A7  6E6A              pushm   r6-r10
  FFF461A9  FBF2B8DC0000      mov.l   #byte_DCB8, r15  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF461AF  EF37              mov.l   r3, r7
  FFF461B1  EF29              mov.l   r2, r9
  FFF461B3  EF18              mov.l   r1, r8
  FFF461B5  F4F7              btst    #7, [r15].b
  FFF461B7  2157              bne.b   loc_FFF4620E  ; XREF OUT: 0xFFF4620E:loc_FFF4620E
  FFF461B9  FBA2FADC0000      mov.l   #byte_DCFA, r10  ; XREF OUT: 0x0000DCFA:byte_DCFA
  FFF461BF  EFA1              mov.l   r10, r1
  FFF461C1  6663              mov.l   #6, r3
  FFF461C3  754266            mov.l   #66h, r2 ; 'f'
  FFF461C6  6606              mov.l   #0, r6
  FFF461C8  7F88              sstr.b
  FFF461CA  71A201            add     #1, r10, r2
  FFF461CD  5874              movu.b  [r7], r4
loc_FFF461CF:
  ; XREF IN: 0xFFF461F2(Code_Near_Jump)
  FFF461CF  4B84              add     r8, r4
  FFF461D1  5845              movu.b  [r4], r5
  FFF461D3  FE0625            mov.b   r5, [r6, r2]
  FFF461D6  5875              movu.b  [r7], r5
  FFF461D8  6216              add     #1, r6
  FFF461DA  6215              add     #1, r5
  FFF461DC  C375              mov.b   r5, [r7]
  FFF461DE  5B55              movu.b  r5, r5
  FFF461E0  7555C7            cmp     #-39h, r5
  FFF461E3  2505              bleu.b  loc_FFF461E8  ; XREF OUT: 0xFFF461E8:loc_FFF461E8
  FFF461E5  F87400            mov.b   #0, [r7]
loc_FFF461E8:
  ; XREF IN: 0xFFF461E3(Code_Near_Jump)
  FFF461E8  5B66              movu.b  r6, r6
  FFF461EA  6156              cmp     #5, r6
  FFF461EC  2208              bgeu.b  loc_FFF461F4  ; XREF OUT: 0xFFF461F4:loc_FFF461F4
  FFF461EE  5874              movu.b  [r7], r4
  FFF461F0  4494              cmp     [r9], r4
  FFF461F2  21DD              bne.b   loc_FFF461CF  ; XREF OUT: 0xFFF461CF:loc_FFF461CF
loc_FFF461F4:
  ; XREF IN: 0xFFF461EC(Code_Near_Jump)
  FFF461F4  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF461FA  F453              btst    #3, [r5].b
  FFF461FC  15                beq.s   loc_FFF46201  ; XREF OUT: 0xFFF46201:loc_FFF46201
  FFF461FD  716520            add     #20h, r6, r5 ; ' '
  FFF46200  0C                bra.s   loc_FFF46204  ; XREF OUT: 0xFFF46204:loc_FFF46204
loc_FFF46201:
  ; XREF IN: 0xFFF461FC(Code_Near_Jump)
  FFF46201  716530            add     #30h, r6, r5 ; '0'
loc_FFF46204:
  ; XREF IN: 0xFFF46200(Code_Near_Jump)
  FFF46204  FBF2B8DC0000      mov.l   #byte_DCB8, r15  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF4620A  F0F7              bset    #7, [r15].b
  FFF4620C  C3A5              mov.b   r5, [r10]
loc_FFF4620E:
  ; XREF IN: 0xFFF461B7(Code_Near_Jump)
  FFF4620E  3F6A05            rtsd    #14h, r6-r10
