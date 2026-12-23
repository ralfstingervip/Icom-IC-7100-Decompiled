; ============================================================================
; Function: sub_FFF3847E
; Address:  0xFFF3847E - 0xFFF384B3 (size=53 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3847E:
  ; XREF IN: 0xFFF384B7(Data_Offset)
  FFF3847E  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38484  5845              movu.b  [r4], r5
  FFF38486  6135              cmp     #3, r5
  FFF38488  200C              beq.b   loc_FFF38494  ; XREF OUT: 0xFFF38494:loc_FFF38494
  FFF3848A  6185              cmp     #8, r5
  FFF3848C  200D              beq.b   loc_FFF38499  ; XREF OUT: 0xFFF38499:loc_FFF38499
  FFF3848E  61A5              cmp     #0Ah, r5
  FFF38490  2018              beq.b   loc_FFF384A8  ; XREF OUT: 0xFFF384A8:loc_FFF384A8
  FFF38492  2E20              bra.b   loc_FFF384B2  ; XREF OUT: 0xFFF384B2:loc_FFF384B2
loc_FFF38494:
  ; XREF IN: 0xFFF38488(Code_Near_Jump)
  FFF38494  754191            mov.l   #-6Fh, r1
  FFF38497  2E14              bra.b   loc_FFF384AB  ; XREF OUT: 0xFFF384AB:loc_FFF384AB
loc_FFF38499:
  ; XREF IN: 0xFFF3848C(Code_Near_Jump)
  FFF38499  058E4601          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF3849D  6101              cmp     #0, r1
  FFF3849F  1D                bne.s   loc_FFF384A4  ; XREF OUT: 0xFFF384A4:loc_FFF384A4
  FFF384A0  754193            mov.l   #-6Dh, r1
  FFF384A3  08                bra.s   loc_FFF384AB  ; XREF OUT: 0xFFF384AB:loc_FFF384AB
loc_FFF384A4:
  ; XREF IN: 0xFFF3849F(Code_Near_Jump)
  FFF384A4  754192            mov.l   #-6Eh, r1
  FFF384A7  0C                bra.s   loc_FFF384AB  ; XREF OUT: 0xFFF384AB:loc_FFF384AB
loc_FFF384A8:
  ; XREF IN: 0xFFF38490(Code_Near_Jump)
  FFF384A8  754194            mov.l   #-6Ch, r1
loc_FFF384AB:
  ; XREF IN: 0xFFF38497(Code_Near_Jump), 0xFFF384A3(Code_Near_Jump), 0xFFF384A7(Code_Near_Jump)
  FFF384AB  05423C00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF384AF  382FEF            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF384B2:
  ; XREF IN: 0xFFF38492(Code_Near_Jump)
  FFF384B2  02                rts
