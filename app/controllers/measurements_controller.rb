class MeasurementsController < ApplicationController
  helper_method :sort_column, :sort_direction, :filter_params

  def index
    @measurements = apply_filters(Measurement.all)
                      .order(sort_column => sort_direction)
  end

  private

  def apply_filters(scope)
    scope = scope.by_layout(params[:layout]) if params[:layout].present?
    scope = scope.by_contestant(params[:contestant_id]) if params[:contestant_id].present?
    scope
  end

  def sort_column
    Measurement.column_names.include?(params[:sort]) ? params[:sort] : "performance"
  end

  def sort_direction
    %w[asc desc].include?(params[:direction]) ? params[:direction] : "desc"
  end

  def filter_params
    params.slice(:layout, :contestant_id).permit!
  end
end
