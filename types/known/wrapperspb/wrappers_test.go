package wrapperspb

import (
	"math"
	"testing"

	"github.com/stretchr/testify/require"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/wrapperspb"
)

func TestSignedZero(t *testing.T) {
	for _, value := range []float64{0, math.Copysign(0, -1)} {
		t.Run("double", func(t *testing.T) {
			m := wrapperspb.Double(value)
			want, err := proto.Marshal(m)
			require.NoError(t, err)
			v := (*DoubleValue)(m)
			require.Equal(t, len(want), v.SizeVT())
			got, err := v.MarshalVT()
			require.NoError(t, err)
			require.Equal(t, want, got)
		})
		t.Run("float", func(t *testing.T) {
			m := wrapperspb.Float(float32(value))
			want, err := proto.Marshal(m)
			require.NoError(t, err)
			v := (*FloatValue)(m)
			require.Equal(t, len(want), v.SizeVT())
			got, err := v.MarshalVT()
			require.NoError(t, err)
			require.Equal(t, want, got)
		})
	}
}
