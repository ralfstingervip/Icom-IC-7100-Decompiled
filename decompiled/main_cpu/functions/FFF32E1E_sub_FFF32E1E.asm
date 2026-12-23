; ============================================================================
; Function: sub_FFF32E1E
; Address:  0xFFF32E1E - 0xFFF32E6D (size=79 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF6B4A0 (sub_FFF6B4A0) [Code_Near_Call]
;   -> 0xFFF33178 (sub_FFF33178) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF6B7AA (sub_FFF6B7AA) [Code_Near_Call]
; ============================================================================

sub_FFF32E1E:
  ; XREF IN: 0xFFF81834(Data_Offset)
  FFF32E1E  7100EC            add     #-14h, sp, sp
  FFF32E21  EF01              mov.l   sp, r1
  FFF32E23  754314            mov.l   #14h, r3
  FFF32E26  754220            mov.l   #20h, r2 ; ' '
  FFF32E29  7F88              sstr.b
  FFF32E2B  EF01              mov.l   sp, r1
  FFF32E2D  754214            mov.l   #14h, r2
  FFF32E30  05708603          bsr.a   sub_FFF6B4A0  ; XREF OUT: 0xFFF6B4A0:sub_FFF6B4A0
  FFF32E34  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32E3A  754314            mov.l   #14h, r3
  FFF32E3D  754220            mov.l   #20h, r2 ; ' '
  FFF32E40  7F88              sstr.b
  FFF32E42  FB52FBB10000      mov.l   #byte_B1FB, r5  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF32E48  F85416            mov.b   #16h, [r5]
  FFF32E4B  EF02              mov.l   sp, r2
  FFF32E4D  715101            add     #1, r5, r1
  FFF32E50  754313            mov.l   #13h, r3
  FFF32E53  392503            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF32E56  396DB8            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF32E59  05518903          bsr.a   sub_FFF6B7AA  ; XREF OUT: 0xFFF6B7AA:sub_FFF6B7AA
  FFF32E5D  6101              cmp     #0, r1
  FFF32E5F  210C              bne.b   loc_FFF32E6B  ; XREF OUT: 0xFFF32E6B:loc_FFF32E6B
  FFF32E61  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF32E67  F9449400          mov.b   #0, 94h[r4]
loc_FFF32E6B:
  ; XREF IN: 0xFFF32E5F(Code_Near_Jump)
  FFF32E6B  6705              rtsd    #5
