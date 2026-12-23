; ============================================================================
; Function: sub_FFF0A010
; Address:  0xFFF0A010 - 0xFFF0A053 (size=67 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF09ECD (sub_FFF09ECD) [Code_Near_Call]
; ============================================================================

sub_FFF0A010:
  ; XREF IN: 0xFFF7DC54(Data_Offset)
  FFF0A010  6E68              pushm   r6-r8
  FFF0A012  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A018  B0DF              movu.b  3[r5], r7
  FFF0A01A  6626              mov.l   #2, r6
  FFF0A01C  6127              cmp     #2, r7
  FFF0A01E  2A30              bgt.b   loc_FFF0A04E  ; XREF OUT: 0xFFF0A04E:loc_FFF0A04E
  FFF0A020  056B0103          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF0A024  EF18              mov.l   r1, r8
  FFF0A026  0575B8FF          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF0A02A  05A58503          bsr.a   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF0A02E  6101              cmp     #0, r1
  FFF0A030  2119              bne.b   loc_FFF0A049  ; XREF OUT: 0xFFF0A049:loc_FFF0A049
  FFF0A032  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF0A038  B0CD              movu.b  3[r4], r5
  FFF0A03A  6105              cmp     #0, r5
  FFF0A03C  210D              bne.b   loc_FFF0A049  ; XREF OUT: 0xFFF0A049:loc_FFF0A049
  FFF0A03E  EF71              mov.l   r7, r1
  FFF0A040  398DFE            bsr.w   sub_FFF09ECD  ; XREF OUT: 0xFFF09ECD:sub_FFF09ECD
  FFF0A043  6101              cmp     #0, r1
  FFF0A045  1C                bne.s   loc_FFF0A049  ; XREF OUT: 0xFFF0A049:loc_FFF0A049
  FFF0A046  6606              mov.l   #0, r6
  FFF0A048  0E                bra.s   loc_FFF0A04E  ; XREF OUT: 0xFFF0A04E:loc_FFF0A04E
loc_FFF0A049:
  ; XREF IN: 0xFFF0A030(Code_Near_Jump), 0xFFF0A03C(Code_Near_Jump), 0xFFF0A045(Code_Near_Jump)
  FFF0A049  6108              cmp     #0, r8
  FFF0A04B  13                beq.s   loc_FFF0A04E  ; XREF OUT: 0xFFF0A04E:loc_FFF0A04E
  FFF0A04C  6616              mov.l   #1, r6
loc_FFF0A04E:
  ; XREF IN: 0xFFF0A01E(Code_Near_Jump), 0xFFF0A048(Code_Near_Jump), 0xFFF0A04B(Code_Near_Jump)
  FFF0A04E  EF61              mov.l   r6, r1
  FFF0A050  3F6803            rtsd    #0Ch, r6-r8
