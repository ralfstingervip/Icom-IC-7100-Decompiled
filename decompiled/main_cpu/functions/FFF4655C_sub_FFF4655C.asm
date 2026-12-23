; ============================================================================
; Function: sub_FFF4655C
; Address:  0xFFF4655C - 0xFFF46635 (size=217 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46556 (sub_FFF46159) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF46635 (sub_FFF46635) [Code_Near_Call]
;   -> 0xFFF46690 (sub_FFF46690) [Code_Near_Call]
;   -> 0xFFF6DA77 (sub_FFF6DA77) [Code_Near_Call]
;   -> 0xFFF44327 (sub_FFF44327) [Code_Near_Call]
;   -> 0xFFF58328 (sub_FFF58328) [Code_Near_Call]
;   -> 0xFFF4B6C2 (sub_FFF4B6C2) [Code_Near_Call]
;   -> 0xFFF11A7B (sub_FFF11A7B) [Code_Near_Call]
;   -> 0xFFF46A5E (sub_FFF46A5E) [Code_Near_Call]
;   -> 0xFFF06F55 (sub_FFF06F55) [Code_Near_Call]
; ============================================================================

sub_FFF4655C:
  ; XREF IN: 0xFFF46556(Code_Near_Call)
  FFF4655C  6E67              pushm   r6-r7
  FFF4655E  5814              movu.b  [r1], r4
  FFF46560  EF16              mov.l   r1, r6
  FFF46562  755440            cmp     #40h, r4 ; '@'
  FFF46565  212E              bne.b   loc_FFF46593  ; XREF OUT: 0xFFF46593:loc_FFF46593
  FFF46567  FB72BADC0000      mov.l   #byte_DCBA, r7  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF4656D  F076              bset    #6, [r7].b
  FFF4656F  FBF2E5DC0000      mov.l   #byte_DCE5, r15  ; XREF OUT: 0x0000DCE5:byte_DCE5
  FFF46575  F8F441            mov.b   #41h, [r15] ; 'A'
  FFF46578  FB12E6DC0000      mov.l   #byte_DCE6, r1  ; XREF OUT: 0x0000DCE6:byte_DCE6
  FFF4657E  754314            mov.l   #14h, r3
  FFF46581  754220            mov.l   #20h, r2 ; ' '
  FFF46584  7F88              sstr.b
  FFF46586  EF61              mov.l   r6, r1
  FFF46588  39AD00            bsr.w   sub_FFF46635  ; XREF OUT: 0xFFF46635:sub_FFF46635
  FFF4658B  6101              cmp     #0, r1
  FFF4658D  3BA300            bne.w   loc_FFF46630  ; XREF OUT: 0xFFF46630:loc_FFF46630
  FFF46590  38A200            bra.w   loc_FFF46632  ; XREF OUT: 0xFFF46632:loc_FFF46632
loc_FFF46593:
  ; XREF IN: 0xFFF46565(Code_Near_Jump)
  FFF46593  FB52BADC0000      mov.l   #byte_DCBA, r5  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF46599  EF57              mov.l   r5, r7
  FFF4659B  F456              btst    #6, [r5].b
  FFF4659D  3A9500            beq.w   loc_FFF46632  ; XREF OUT: 0xFFF46632:loc_FFF46632
  FFF465A0  FBF2E5DC0000      mov.l   #byte_DCE5, r15  ; XREF OUT: 0x0000DCE5:byte_DCE5
  FFF465A6  44F4              cmp     [r15], r4
  FFF465A8  3B8800            bne.w   loc_FFF46630  ; XREF OUT: 0xFFF46630:loc_FFF46630
  FFF465AB  EF61              mov.l   r6, r1
  FFF465AD  398800            bsr.w   sub_FFF46635  ; XREF OUT: 0xFFF46635:sub_FFF46635
  FFF465B0  6101              cmp     #0, r1
  FFF465B2  15                beq.s   loc_FFF465B7  ; XREF OUT: 0xFFF465B7:loc_FFF465B7
  FFF465B3  F07E              bclr    #6, [r7].b
  FFF465B5  2E6C              bra.b   loc_FFF46621  ; XREF OUT: 0xFFF46621:loc_FFF46621
loc_FFF465B7:
  ; XREF IN: 0xFFF465B2(Code_Near_Jump)
  FFF465B7  5865              movu.b  [r6], r5
  FFF465B9  755543            cmp     #43h, r5 ; 'C'
  FFF465BC  2165              bne.b   loc_FFF46621  ; XREF OUT: 0xFFF46621:loc_FFF46621
  FFF465BE  FB62E6DC0000      mov.l   #byte_DCE6, r6  ; XREF OUT: 0x0000DCE6:byte_DCE6
  FFF465C4  EF61              mov.l   r6, r1
  FFF465C6  754214            mov.l   #14h, r2
  FFF465C9  39C700            bsr.w   sub_FFF46690  ; XREF OUT: 0xFFF46690:sub_FFF46690
  FFF465CC  FB1256EA0000      mov.l   #byte_EA56, r1  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF465D2  EF62              mov.l   r6, r2
  FFF465D4  754314            mov.l   #14h, r3
  FFF465D7  7F8F              smovf
  FFF465D9  FB12E8E90000      mov.l   #byte_E9E8, r1  ; XREF OUT: 0x0000E9E8:byte_E9E8
  FFF465DF  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF465E5  66C3              mov.l   #0Ch, r3
  FFF465E7  7F8F              smovf
  FFF465E9  EF61              mov.l   r6, r1
  FFF465EB  058C7402          bsr.a   sub_FFF6DA77  ; XREF OUT: 0xFFF6DA77:sub_FFF6DA77
  FFF465EF  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF465F5  0532DDFF          bsr.a   sub_FFF44327  ; XREF OUT: 0xFFF44327:sub_FFF44327
  FFF465F9  052F1D01          bsr.a   sub_FFF58328  ; XREF OUT: 0xFFF58328:sub_FFF58328
  FFF465FD  05C55000          bsr.a   sub_FFF4B6C2  ; XREF OUT: 0xFFF4B6C2:sub_FFF4B6C2
  FFF46601  6602              mov.l   #0, r2
  FFF46603  6631              mov.l   #3, r1
  FFF46605  0576B4FC          bsr.a   sub_FFF11A7B  ; XREF OUT: 0xFFF11A7B:sub_FFF11A7B
  FFF46609  FB1256EA0000      mov.l   #byte_EA56, r1  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF4660F  054F0400          bsr.a   sub_FFF46A5E  ; XREF OUT: 0xFFF46A5E:sub_FFF46A5E
  FFF46613  FB52E7E90000      mov.l   #byte_E9E7, r5  ; XREF OUT: 0x0000E9E7:byte_E9E7
  FFF46619  F07E              bclr    #6, [r7].b
  FFF4661B  F05E              bclr    #6, [r5].b
  FFF4661D  053809FC          bsr.a   sub_FFF06F55  ; XREF OUT: 0xFFF06F55:sub_FFF06F55
loc_FFF46621:
  ; XREF IN: 0xFFF465B5(Code_Near_Jump), 0xFFF465BC(Code_Near_Jump)
  FFF46621  FBF2E5DC0000      mov.l   #byte_DCE5, r15  ; XREF OUT: 0x0000DCE5:byte_DCE5
  FFF46627  58F5              movu.b  [r15], r5
  FFF46629  6215              add     #1, r5
  FFF4662B  C3F5              mov.b   r5, [r15]
  FFF4662D  3F6702            rtsd    #8, r6-r7
loc_FFF46630:
  ; XREF IN: 0xFFF4658D(Code_Near_Jump), 0xFFF465A8(Code_Near_Jump)
  FFF46630  F07E              bclr    #6, [r7].b
loc_FFF46632:
  ; XREF IN: 0xFFF46590(Code_Near_Jump), 0xFFF4659D(Code_Near_Jump)
  FFF46632  3F6702            rtsd    #8, r6-r7
