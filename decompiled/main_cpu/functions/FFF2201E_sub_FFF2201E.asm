; ============================================================================
; Function: sub_FFF2201E
; Address:  0xFFF2201E - 0xFFF2204E (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF2201E:
  ; XREF IN: 0xFFF7F414(Data_Offset)
  FFF2201E  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF22024  5845              movu.b  [r4], r5
  FFF22026  6105              cmp     #0, r5
  FFF22028  2112              bne.b   loc_FFF2203A  ; XREF OUT: 0xFFF2203A:loc_FFF2203A
  FFF2202A  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF22030  5A453001          movu.b  130h[r4], r5
  FFF22034  6601              mov.l   #0, r1
  FFF22036  6105              cmp     #0, r5
  FFF22038  2015              beq.b   loc_FFF2204D  ; XREF OUT: 0xFFF2204D:loc_FFF2204D
loc_FFF2203A:
  ; XREF IN: 0xFFF22028(Code_Near_Jump)
  FFF2203A  6603              mov.l   #0, r3
  FFF2203C  FB22FB1FF2FF      mov.l   #sub_FFF21FFB, r2  ; XREF OUT: 0xFFF21FFB:sub_FFF21FFB
  FFF22042  EF34              mov.l   r3, r4
  FFF22044  754123            mov.l   #23h, r1 ; '#'
  FFF22047  0526EFFE          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF2204B  6611              mov.l   #1, r1
loc_FFF2204D:
  ; XREF IN: 0xFFF22038(Code_Near_Jump)
  FFF2204D  02                rts
